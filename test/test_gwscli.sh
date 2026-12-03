#!/usr/bin/env bash
#
# test_gwscli.sh - Test install/gwscli.sh installs gwscli and it runs
#
set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

# XDG / PATH setup (independent CI step does not inherit install_minimum.sh exports)
export XDG_BIN_HOME="${XDG_BIN_HOME:-$HOME/.local/bin}"
export PATH="$XDG_BIN_HOME:$PATH"

DOT_PATH=$(cd "$(dirname "$0")/.." && pwd)
GWSCLI="${XDG_BIN_HOME}/gwscli"

echo "=========================================="
echo "  gwscli Tests"
echo "=========================================="
echo ""

test_result=0

fail() {
    echo -e "${RED}✗ FAIL:${NC} $1"
    test_result=1
}

pass() {
    echo -e "${GREEN}✓ PASS:${NC} $1"
}

# Test 1: gwscli.sh runs and installs gwscli (downloads from dl.google.com)
echo "Test 1: Run install/gwscli.sh"
if GWSCLI_INSTALL_DIR="${XDG_BIN_HOME}" "${DOT_PATH}/install/gwscli.sh"; then
    pass "install/gwscli.sh completed"
else
    fail "install/gwscli.sh failed"
    exit 1
fi

# Test 2: gwscli binary exists
echo ""
echo "Test 2: Check gwscli binary"
if [[ -x "$GWSCLI" ]]; then
    pass "gwscli installed at $GWSCLI"
else
    fail "gwscli not found at $GWSCLI"
    exit 1
fi

# Test 3: gwscli version runs
echo ""
echo "Test 3: Check gwscli version"
if version=$("$GWSCLI" version 2>/dev/null); then
    pass "gwscli runs (version: $version)"
else
    fail "gwscli version failed"
fi

echo ""
echo "=========================================="
if [[ $test_result -eq 0 ]]; then
    echo -e "${GREEN}All tests passed!${NC}"
else
    echo -e "${RED}Some tests failed!${NC}"
fi
echo "=========================================="

exit $test_result
