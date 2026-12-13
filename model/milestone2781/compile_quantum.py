"""Compile outstanding quantum translations in dependency order under the passive guard."""
import json
from pathlib import Path
import runpy
import sys
import time

from compile_new import module, slot

directory = Path(__file__).resolve().parent
families = [
    (2507, 2534, "qstatex", "QuantumState"),
    (2535, 2556, "gatex", "QuantumGate"),
    (2557, 2586, "qalgx", "QuantumAlgorithm"),
    (2587, 2612, "qcplxx", "QuantumComplexity"),
    (2613, 2636, "qcommx", "QuantumCommunication"),
    (2637, 2668, "qcodex", "QuantumCode"),
    (2669, 2692, "qsimx", "QuantumSimulation"),
    (2693, 2714, "qlearnx", "QuantumLearning"),
    (2715, 2736, "qlimitx", "QuantumLimit"),
    (2737, 2748, "valid", "QuantumValidation"),
    (2749, 2754, "hand", "QuantumHandoff"),
]

def next_position():
    state = json.loads(Path("CONTINUATION_STATE.json").read_bytes())
    return state["translation_cursor"]["next_position"]

def run(family):
    for first, last, key, stem in families:
        if family not in (key, "remaining") or last < next_position():
            continue
        if next_position() < first:
            raise ValueError(f"Entry {next_position()} precedes {key}")
        modules = [stem + suffix for suffix in (
            "Operations", "Witnesses", "FormsCommon", "Independent", "External", "Execution"
        )]
        if key in {"qcodex", "qsimx", "qlearnx", "qlimitx"}:
            modules.insert(0, "FiniteLiteral")
        for name in modules:
            while not slot.safe(slot.sample(), extra=1):
                time.sleep(10)
            module("SFT.MathematicsTranslation." + name)
        runpy.run_path(str(directory / (key + "_record.py")), run_name="__main__")
        if next_position() != last + 1:
            raise RuntimeError(f"Registrar stopped at {next_position()} in {key}")

if __name__ == "__main__":
    if len(sys.argv) != 2 or sys.argv[1] not in {"remaining", *(row[2] for row in families)}:
        raise SystemExit("Expected a registered quantum family or remaining")
    run(sys.argv[1])
