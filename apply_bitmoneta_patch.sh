#!/usr/bin/env bash
set -euo pipefail
echo "[BitMoneta] Applying patch to src/chainparams.cpp"
git -C bitcoin-src checkout .
git -C bitcoin-src apply ../src_patch/chainparams_bitmoneta.patch
echo "[BitMoneta] Patch applied"
