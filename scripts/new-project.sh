#!/usr/bin/env bash
# new-project.sh — Initialize a new project for the Claude Code pipeline.
# Usage: ./scripts/new-project.sh <project-slug> [--dry-run]
#
# Creates:
#   project-specs/{slug}-setup.md   (copy of TEMPLATE.md)
#   project-tasks/                  (written by @project-manager-senior)
#   project-docs/                   (written by @ux-architect)

set -euo pipefail

SLUG="${1:-}"
DRY_RUN="${2:-}"

RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
BOLD='\033[1m'
RESET='\033[0m'

if [[ -z "$SLUG" ]]; then
  echo -e "${RED}ERROR:${RESET} No project slug provided."
  echo "Usage: $0 <project-slug>"
  echo "Example: $0 retroboard"
  exit 1
fi

# Validate slug: lowercase letters, numbers, hyphens only
if [[ ! "$SLUG" =~ ^[a-z0-9][a-z0-9-]*[a-z0-9]$ ]]; then
  echo -e "${RED}ERROR:${RESET} Slug must be lowercase letters, numbers, and hyphens only."
  echo "Examples: retroboard, slack-summarizer, ai-todo-app"
  exit 1
fi

SPEC_FILE="project-specs/${SLUG}-setup.md"
TEMPLATE="project-specs/TEMPLATE.md"

if [[ ! -f "$TEMPLATE" ]]; then
  echo -e "${RED}ERROR:${RESET} Template not found at $TEMPLATE"
  echo "Are you running from the repo root?"
  exit 1
fi

if [[ "$DRY_RUN" == "--dry-run" ]]; then
  echo -e "${CYAN}DRY RUN — no files will be created${RESET}"
  echo "Would create: $SPEC_FILE"
  echo "Would ensure: project-tasks/ and project-docs/ exist"
  exit 0
fi

if [[ -f "$SPEC_FILE" ]]; then
  echo -e "${RED}ERROR:${RESET} Spec already exists: $SPEC_FILE"
  echo "Delete it first or choose a different slug."
  exit 1
fi

# Create directories and copy template
mkdir -p project-tasks project-docs
cp "$TEMPLATE" "$SPEC_FILE"

echo -e "${GREEN}${BOLD}✓ Project initialized: ${SLUG}${RESET}"
echo ""
echo -e "${BOLD}Spec file created:${RESET}"
echo "  $SPEC_FILE"
echo ""
echo -e "${BOLD}Next steps:${RESET}"
echo ""
echo -e "  ${CYAN}1. Run the Discovery Phase${RESET}"
echo "     Guide: strategy/claude-code/idea-to-spec.md"
echo "     In Claude Code, activate:"
echo "       @trend-researcher       (market intelligence)"
echo "       @feedback-synthesizer   (user pain points)"
echo "       @product-manager        (PRD + feature list)"
echo ""
echo -e "  ${CYAN}2. Fill in the spec file${RESET}"
echo "     Edit:     $SPEC_FILE"
echo "     Validate: ./tests/validate-spec.sh $SPEC_FILE"
echo ""
echo -e "  ${CYAN}3. Launch the pipeline in Claude Code${RESET}"
echo "     Open Claude Code in the project directory and run:"
echo ""
echo "     Please spawn an agents-orchestrator to execute complete"
echo "     development pipeline for project-specs/${SLUG}-setup.md."
echo "     Run autonomous workflow: project-manager-senior → ArchitectUX →"
echo "     [Developer ↔ EvidenceQA task-by-task loop] → testing-reality-checker."
echo "     Each task must pass QA before advancing."
echo ""
