#!/usr/bin/env bash
set -euo pipefail
gnokey query "vm/qrender" -data "gno.land/r/g148uy05etg6p3p4nekr53uf66e53z040ztch3dd/v2/sentinel:" -remote "https://rpc.onyx.testnets.gno.land:443"
echo ""
gnokey query "vm/qrender" -data "gno.land/r/g148uy05etg6p3p4nekr53uf66e53z040ztch3dd/v2/sentinel:incidents" -remote "https://rpc.onyx.testnets.gno.land:443"
