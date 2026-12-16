set -eu
export LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 RUST_MIN_STACK=268435456 LEAN_ABORT_ON_PANIC=1 TMPDIR="$PWD" LEAN_PATH="/private/tmp/sft-external-1349/strict/trial0395bbabbba:/private/tmp/sft-external-1349/strict:/Volumes/SFTReleaseBuild/native-fresh-20261213/.lake/build/lib/lean"
ulimit -S -s 65520
policy="(version 1)(allow default)(deny network*)(deny file-write*)(allow file-write* (subpath \"$PWD\") (literal \"/dev/null\"))"
exec /usr/bin/sandbox-exec -p "$policy" "$@"
