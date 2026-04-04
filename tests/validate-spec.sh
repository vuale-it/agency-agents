#!/usr/bin/env bash
# Validates a project spec file has all required sections.
# Usage: ./tests/validate-spec.sh project-specs/my-project-setup.md

SPEC_FILE="${1:-}"
ERRORS=0

check_section() {
  local section="$1"
  if ! grep -qi "$section" "$SPEC_FILE"; then
    echo "ERROR: Missing section: $section"
    ERRORS=$((ERRORS + 1))
  fi
}

if [[ -z "$SPEC_FILE" || ! -f "$SPEC_FILE" ]]; then
  echo "Usage: $0 <spec-file>"
  exit 1
fi

check_section "Product Name"
check_section "One-Line Description"
check_section "Core Problem"
check_section "Target User"
check_section "Core Features"
check_section "Technical Stack"
check_section "Out of Scope"
check_section "Success Criteria"

if [[ $ERRORS -gt 0 ]]; then
  echo "FAIL: $ERRORS section(s) missing from spec."
  exit 1
fi

echo "PASS: Spec file is valid."
exit 0
