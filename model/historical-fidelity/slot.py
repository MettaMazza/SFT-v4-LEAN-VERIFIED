"""Shared macOS admission and monitoring for the restoration builds."""
import fcntl
import os
from pathlib import Path
import re
import signal
import subprocess as sp
import sys
import time

GIB = 1024 ** 2  # All sizes below are KiB, matching ps.
LIMIT = 32 * GIB
CACHE = Path.home() / 'Library/Caches/sft-restored-lean'


def sample():
    def read(*args):
        return sp.check_output(args, text=True, timeout=2)
    rows = read('ps', '-axo', 'pid,rss,comm').splitlines()[1:]
    jobs = {}
    for row in rows:
        pid, rss, command = row.split(None, 2)
        if Path(command).name == 'lean':
            jobs[int(pid)] = int(rss)
    total = int(read('sysctl', '-n', 'hw.memsize')) // 1024
    normal = int(read('sysctl', '-n', 'kern.memorystatus_vm_pressure_level')) == 1
    report = read('/usr/bin/memory_pressure', '-Q')
    match = re.search(r'^System-wide memory free percentage:\s*(\d+)%\s*$', report, re.M)
    if not match or not 0 <= int(match[1]) <= 100:
        raise RuntimeError('Missing macOS system-wide memory reading')
    free = total * int(match[1]) // 100
    return jobs, free, total, normal


def safe(snapshot, extra=0):
    jobs, free, total, normal = snapshot
    # Reserve every running job's remaining growth plus a sampling margin.
    reserved = sum(max(LIMIT, rss) for rss in jobs.values()) + extra * LIMIT
    growth = reserved - sum(jobs.values())
    return (normal and len(jobs) + extra <= 24 and reserved <= 192 * GIB
            and free >= total // 4 + growth + 8 * GIB)


def monitor(children):
    try:
        state = sample()
        if safe(state):
            return state
        raise RuntimeError('Restoration resource stop: insufficient reserve or elevated pressure')
    except BaseException:
        for child in children:
            if child.poll() is None:
                child.terminate()
        raise


def stop_owned(child):
    # Only a process launched by this invocation can be stopped here.
    if child is None or child.poll() is not None:
        return
    child.terminate()
    try:
        child.wait(timeout=5)
    except sp.TimeoutExpired:
        child.kill()
        child.wait()


def run_guarded(cancelled, args=None, *, cwd=None, env=None, stdout=None, stderr=None, expected_binary=None):
    args = sys.argv[1:] if args is None else args
    lane = 'small' if os.environ.get('SFT_SMALL_CHECK') == '1' else 'focused'
    # Independent milestone proofs share the launch lock and all process and memory checks.
    requested_lane = os.environ.get('SFT_FORWARD_LANE')
    if lane == 'small' and requested_lane in ('linear', 'combinatorics', 'graph-math'):
        lane = 'forward-' + requested_lane
    CACHE.mkdir(parents=True, exist_ok=True)

    def acquire(stream):
        while not cancelled():
            try:
                fcntl.flock(stream, fcntl.LOCK_EX | fcntl.LOCK_NB)
                return
            except BlockingIOError:
                time.sleep(.2)
        raise SystemExit(128 + cancelled())

    with (CACHE / (lane + '.lock')).open('a') as lock:
        acquire(lock)
        child = None
        try:
            with (CACHE / (lane + '.waiting')).open('a') as waiting:
                acquire(waiting)
                with (CACHE / 'launch.lock').open('a') as gate:
                    acquire(gate)
                    if cancelled():
                        return 128 + cancelled()
                    if not safe(sample(), extra=1):
                        print('Proof withheld before toolchain lookup: insufficient reserve or elevated pressure', file=sys.stderr)
                        return 75
                    lean = sp.check_output(['elan', 'which', 'lean'], text=True, cwd=cwd, env=env).strip()
                    if expected_binary is not None and Path(lean).resolve() != expected_binary:
                        raise RuntimeError('Selected Lean executable changed')
                    if not safe(sample(), extra=1):
                        print('Proof withheld: insufficient system-wide reserve or elevated pressure', file=sys.stderr)
                        return 75
                    if cancelled():
                        return 128 + cancelled()
                    child = sp.Popen([lean, '-j1', '-M32768', *args], cwd=cwd, stdout=stdout, stderr=stderr,
                                     env=dict(os.environ if env is None else env, LEAN_NUM_THREADS='1'))
            while child.poll() is None:
                if cancelled():
                    return 128 + cancelled()
                state = sample()
                jobs = state[0]
                if child.poll() is not None:
                    break
                if child.pid not in jobs and safe(state):
                    try:
                        child.wait(timeout=.1)
                        break
                    except sp.TimeoutExpired:
                        # The process table and memory counters are sampled separately.
                        # Refresh the table once before acting on a missing owned PID.
                        state = sample()
                        jobs = state[0]
                        if child.poll() is not None:
                            break
                if not safe(state) or child.pid not in jobs or jobs[child.pid] > LIMIT:
                    print("Guard sample", state, "owned PID", child.pid, file=sys.stderr)
                    print('Resource stop: reserve, pressure, process visibility or proof RSS limit', file=sys.stderr)
                    return 75
                time.sleep(.4)
            return child.returncode if child.returncode >= 0 else 128 - child.returncode
        finally:
            stop_owned(child)


def main(args=None, **options):
    # Defer cancellation through Popen so the child handle is always available.
    received = 0
    def cancel(number, frame):
        nonlocal received
        received = number
    previous = {sig: signal.signal(sig, cancel) for sig in (signal.SIGINT, signal.SIGTERM, signal.SIGHUP)}
    try:
        return run_guarded(lambda: received, args, **options)
    finally:
        for sig, handler in previous.items():
            signal.signal(sig, handler)


if __name__ == '__main__':
    sys.exit(main())
