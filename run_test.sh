#!/bin/bash
# Helper script to load .env and run tests

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo "Loading environment variables from .env file..."

# Check if .env exists
if [ ! -f .env ]; then
    echo -e "${RED}Error: .env file not found${NC}"
    echo ""
    echo "Please create a .env file with your credentials:"
    echo "  cp .env.example .env"
    echo "  # Then edit .env with your actual credentials"
    exit 1
fi

# Load .env file
set -a
source .env
set +a

# Check required variables
MISSING=()
[ -z "$PRIVY_APP_ID" ] && MISSING+=("PRIVY_APP_ID")
[ -z "$PRIVY_APP_SECRET" ] && MISSING+=("PRIVY_APP_SECRET")
[ -z "$PRIVY_USER_ID" ] && MISSING+=("PRIVY_USER_ID")

if [ ${#MISSING[@]} -gt 0 ]; then
    echo -e "${RED}Error: Missing required environment variables:${NC}"
    for var in "${MISSING[@]}"; do
        echo "  - $var"
    done
    echo ""
    echo "Please edit .env and fill in all required values"
    exit 1
fi

echo -e "${GREEN}✓ Environment variables loaded${NC}"
echo "  App ID: $PRIVY_APP_ID"
echo "  User ID: $PRIVY_USER_ID"
echo ""

# Run the test
echo "Running test..."
echo ""
python3 test_real_api.py
