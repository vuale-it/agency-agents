# Full Product Pipeline: Idea → Functional App (Claude Code)

> Input: product idea in plain English.
> Output: functional application, validated by QA.
>
> **Prerequisite:** `./scripts/install.sh --tool claude-code` (installs 152 agents to `~/.claude/agents/`)

---

## Pipeline Architecture

```
PRODUCT IDEA
     │
     ▼
┌──────────────────────────────────────────────────────────────┐
│ PHASE 0: DISCOVERY  (You drive — ~30–60 min)                 │
│                                                              │
│  @trend-researcher ──┐                                       │
│                      ├─► @product-manager ─► PRD            │
│  @feedback-synthesizer┘                      │              │
│                                              ▼              │
│                              project-specs/{slug}-setup.md  │
│                              ./tests/validate-spec.sh ✓     │
└──────────────────────────────────────────────────────────────┘
     │
     ▼  (spawn agents-orchestrator — fully autonomous from here)
┌──────────────────────────────────────────────────────────────┐
│ PHASE 1: PLANNING  (Orchestrated)                            │
│                                                              │
│  @project-manager-senior                                     │
│  └─► project-tasks/{slug}-tasklist.md                       │
└──────────────────────────────────────────────────────────────┘
     │
     ▼
┌──────────────────────────────────────────────────────────────┐
│ PHASE 2: ARCHITECTURE  (Orchestrated)                        │
│                                                              │
│  @ux-architect                                               │
│  └─► project-docs/{slug}-architecture.md                    │
│  └─► CSS design tokens + component structure                │
└──────────────────────────────────────────────────────────────┘
     │
     ▼
┌──────────────────────────────────────────────────────────────┐
│ PHASE 3: DEV ↔ QA LOOP  (Orchestrated, per task)            │
│                                                              │
│  For each task in tasklist:                                  │
│    @frontend-developer / @backend-architect / @devops-automator
│          ↕ (retry up to 3×)                                 │
│    @evidence-qa  (screenshot-based, defaults to FAIL)       │
│                                                              │
│  ► No task advances without QA PASS                         │
└──────────────────────────────────────────────────────────────┘
     │
     ▼
┌──────────────────────────────────────────────────────────────┐
│ PHASE 4: INTEGRATION  (Orchestrated)                         │
│                                                              │
│  @testing-reality-checker                                    │
│  └─► Final GO / NO-GO decision                              │
│  └─► List of any remaining blockers                         │
└──────────────────────────────────────────────────────────────┘
     │
     ▼
  FUNCTIONAL APPLICATION
```

---

## Quick Start

```bash
# 1. Install agents (one-time setup)
./scripts/install.sh --tool claude-code

# 2. Initialize your project
./scripts/new-project.sh my-product-slug

# 3. Run Discovery Phase (follow strategy/claude-code/idea-to-spec.md)
#    Activate in Claude Code: @trend-researcher, @feedback-synthesizer, @product-manager

# 4. Fill the spec file
#    Edit: project-specs/my-product-slug-setup.md

# 5. Validate
./tests/validate-spec.sh project-specs/my-product-slug-setup.md

# 6. Launch the pipeline in Claude Code (run this in the target project directory)
```

Paste into Claude Code:
```
Please spawn an agents-orchestrator to execute complete development pipeline for
project-specs/my-product-slug-setup.md. Run autonomous workflow:
project-manager-senior → ArchitectUX → [Developer ↔ EvidenceQA task-by-task loop]
→ testing-reality-checker. Each task must pass QA before advancing.
```

---

## Phase Details

### Phase 0: Discovery (Human-Driven)

| What | Detail |
|------|--------|
| **Who** | You, invoking agents in Claude Code sessions |
| **Guide** | `strategy/claude-code/idea-to-spec.md` |
| **Output** | `project-specs/{slug}-setup.md` |
| **Gate** | `./tests/validate-spec.sh` must PASS before proceeding |

Agents used:

| Agent | Invocation | Output |
|-------|-----------|--------|
| Trend Researcher | `@trend-researcher` | Market Intelligence Brief |
| Feedback Synthesizer | `@feedback-synthesizer` | User Needs Brief |
| Product Manager | `@product-manager` | Lean PRD |

---

### Phase 1: Planning (Orchestrated)

| What | Detail |
|------|--------|
| **Who** | `agents-orchestrator` spawns `project-manager-senior` |
| **Input** | `project-specs/{slug}-setup.md` |
| **Output** | `project-tasks/{slug}-tasklist.md` |

The `project-manager-senior` agent creates a task list where:
- Each task is discrete and implementable (2–4 hours dev work)
- Tasks quote EXACT requirements from the spec
- No features added beyond the spec
- Tasks sequenced correctly: backend before frontend, auth before features

---

### Phase 2: Architecture (Orchestrated)

| What | Detail |
|------|--------|
| **Who** | `agents-orchestrator` spawns `ux-architect` |
| **Input** | Spec + task list |
| **Output** | Architecture doc, CSS tokens, component hierarchy |

The `ux-architect` produces:
- System architecture diagram (text-based)
- Database schema
- REST API endpoint list
- UI component hierarchy
- CSS design tokens / Tailwind config

This is the foundation all developer agents build on.

---

### Phase 3: Dev ↔ QA Loop (Orchestrated, per task)

| What | Detail |
|------|--------|
| **Who** | `agents-orchestrator` manages the loop |
| **Retry limit** | 3 attempts per task, then escalation |
| **QA approach** | Screenshot-based evidence; defaults to FAIL |

Developer agents selected per task type:
- `@frontend-developer` → UI components, pages, interactions
- `@backend-architect` → API routes, DB queries, auth
- `@devops-automator` → deployment config, CI/CD, environment

Loop logic:
```
TASK → Developer implements → @evidence-qa reviews
  ├─ PASS → advance to next task (retry counter resets)
  └─ FAIL → dev retries with QA feedback (max 3×)
              └─ after 3× → mark blocked, continue pipeline
```

---

### Phase 4: Integration (Orchestrated)

| What | Detail |
|------|--------|
| **Who** | `agents-orchestrator` spawns `testing-reality-checker` |
| **Input** | Completed codebase + all QA evidence from Phase 3 |
| **Output** | GO / NO-GO decision + list of remaining issues |

The `testing-reality-checker`:
- Cross-validates all QA evidence
- Tests integration between frontend and backend
- Checks every success criterion from the original spec
- **Defaults to "NEEDS WORK"** unless evidence is overwhelming
- Produces a final production-readiness report

---

## Agent Roster by Phase

| Phase | Agents | Parallel? |
|-------|--------|-----------|
| 0 — Discovery | `@trend-researcher`, `@feedback-synthesizer` | ✅ Yes |
| 0 — Definition | `@product-manager` | ❌ Sequential |
| 1 — Planning | `@project-manager-senior` | ❌ Sequential |
| 2 — Architecture | `@ux-architect` | ❌ Sequential |
| 3 — Dev | `@frontend-developer`, `@backend-architect`, `@devops-automator` | ❌ Per-task |
| 3 — QA | `@evidence-qa` | ❌ After each dev task |
| 4 — Integration | `@testing-reality-checker` | ❌ Final gate |

---

## Common Patterns & Tips

### Context Passing is Non-Negotiable
Agents have no shared memory. Paste the full raw output of each agent into the next
prompt. Do not summarize. Summaries lose specificity, which causes vague implementations.

### Spec Quality = Pipeline Quality
A vague spec → vague task list → poor implementation. The single highest-leverage action
is writing a specific, testable spec with binary success criteria.

### When QA Keeps Failing (3×)
The orchestrator marks the task "blocked" and continues. The `testing-reality-checker` in
Phase 4 will surface all blocked tasks. Fix them manually, then re-run just the failing
task by invoking the appropriate developer agent directly.

### Scope Creep Prevention
Developer agents sometimes add "nice to have" features. The `project-manager-senior` task
list won't include them, and `evidence-qa` will flag them as unexpected. Don't fight
this — it's working as designed.

---

## File Inventory

```
project-specs/
  TEMPLATE.md                     ← Copy this for each new project
  {slug}-setup.md                 ← Filled spec per project (your input)

project-tasks/
  {slug}-tasklist.md              ← Generated by @project-manager-senior

project-docs/
  {slug}-architecture.md          ← Generated by @ux-architect

strategy/claude-code/
  full-pipeline.md                ← This file
  idea-to-spec.md                 ← Discovery phase prompts

tests/
  validate-spec.sh                ← Gate: must PASS before pipeline launch

scripts/
  new-project.sh                  ← Initializes project folder structure
  install.sh                      ← Installs agents to ~/.claude/agents/ (existing)
  convert.sh                      ← Converts agents to other tool formats (existing)
```
