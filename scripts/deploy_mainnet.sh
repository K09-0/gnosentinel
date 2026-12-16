#!/usr/bin/env bash
set -euo pipefail
source "/root/gnosentinel_sandbox/env.sh"
KEYHOME="/root/gnosentinel_sandbox/keyhome"
WORKSPACE="/root/gnosentinel_sandbox/workspace"
ADDR="g148uy05etg6p3p4nekr53uf66e53z040ztch3dd"
RPC_MAIN="https://rpc.gno.land:443"
gnokey query "auth/accounts/${ADDR}" -remote "$RPC_MAIN"
printf "\n" | gnokey maketx addpkg -home "$KEYHOME" -insecure-password-stdin=true -pkgpath "gno.land/p/${ADDR}/sentinel" -pkgdir "$WORKSPACE/p/sentinel" -gas-fee "2000000ugnot" -gas-wanted "30000000" -broadcast -chainid "gnoland-1" -remote "$RPC_MAIN" sentinel_deployer
sleep 15
printf "\n" | gnokey maketx addpkg -home "$KEYHOME" -insecure-password-stdin=true -pkgpath "gno.land/r/${ADDR}/sentinel" -pkgdir "$WORKSPACE/r/sentinel" -gas-fee "3000000ugnot" -gas-wanted "45000000" -broadcast -chainid "gnoland-1" -remote "$RPC_MAIN" sentinel_deployer
