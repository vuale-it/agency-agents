# Project Specs

Each file in this directory is a complete specification for one project.

## Format

Files are named `{project-slug}-setup.md` (e.g., `retroboard-setup.md`).

## How to Create a Spec

Run the initializer script:
```bash
./scripts/new-project.sh <project-slug>
```

Or manually follow the discovery prompts in `strategy/claude-code/idea-to-spec.md`.

## How to Run the Pipeline

Ensure agents are installed:
```bash
./scripts/install.sh --tool claude-code
```

Then trigger the full pipeline in a Claude Code session:
```
Please spawn an agents-orchestrator to execute complete development pipeline for
project-specs/{project-slug}-setup.md. Run autonomous workflow:
project-manager-senior → ArchitectUX → [Developer ↔ EvidenceQA task-by-task loop]
→ testing-reality-checker. Each task must pass QA before advancing.
```
