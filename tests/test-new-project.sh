#!/usr/bin/env bash
# Tests the new-project.sh script with --dry-run flag.

set -euo pipefail

SLUG="test-product-$(date +%s)"

# Should succeed and print a plan without creating files
OUTPUT=$(./scripts/new-project.sh "$SLUG" --dry-run 2>&1)

if echo "$OUTPUT" | grep -q "Would create"; then
  echo "PASS: new-project.sh --dry-run works correctly"
else
  echo "FAIL: Expected 'Would create' in output"
  echo "Got: $OUTPUT"
  exit 1
fi
