# Discovery Phase: Idea → Spec

> **Purpose:** Transform a raw product idea into a complete `project-specs/{slug}-setup.md`
> that feeds directly into the `agents-orchestrator` pipeline in Claude Code.
>
> **Time estimate:** 30–60 minutes of agent prompts + review
>
> **Prerequisite:** Agents installed — `./scripts/install.sh --tool claude-code`
>
> **Output:** A filled-in `project-specs/{your-product}-setup.md`

---

## Before You Start

You need one thing: a product idea in plain English. Example:
> "A Slack bot that automatically summarizes long threads so engineers don't have to read 200 messages."

That's enough to start.

---

## Step 1 — Market Intelligence (Run in Parallel, ~5 min each)

Open two Claude Code sessions and run these simultaneously. Copy both outputs before moving to Step 2.

### Session A — Trend Researcher

```
@trend-researcher

Product Idea: {YOUR IDEA IN ONE SENTENCE}

Investigate:
1. Market size and growth trajectory for this category
2. Top 3–5 direct competitors — what they do well, where they fall short
3. One emerging trend that creates an opening for this product
4. Recommended target user persona (role, context, top frustration with current solutions)

Output a 1-page Market Intelligence Brief with: market size estimate, competitor
comparison table, differentiator opportunity, and recommended target persona.
```

### Session B — Feedback Synthesizer

```
@feedback-synthesizer

Product Idea: {YOUR IDEA IN ONE SENTENCE}

Synthesize likely user pain points for this product category by analyzing:
1. Common complaints about existing solutions in this space (Reddit, App Store reviews,
   Hacker News "Ask HN: tools for X" threads)
2. Features users ask for most but don't get
3. Top 3 "jobs to be done" for this type of product

Output a User Needs Brief with: top 3 pain points (ranked by severity), top 5 requested
features, and a one-paragraph profile of the ideal early adopter.
```

---

## Step 2 — Product Definition (~15–20 min)

Wait for both Step 1 outputs. Then run this in a new Claude Code session.

### Product Manager — PRD

```
@product-manager

Product Idea: {YOUR IDEA}

Market Research:
{PASTE FULL TREND RESEARCHER OUTPUT HERE — do not summarize}

User Research:
{PASTE FULL FEEDBACK SYNTHESIZER OUTPUT HERE — do not summarize}

Create a lean PRD for the MVP. Include:
1. Problem Statement (2–3 sentences, grounded in the research above)
2. Target User (one primary persona only)
3. Core Features List (MVP only — 3–5 features max, each with acceptance criteria)
4. Explicit Out of Scope list (at least 5 items)
5. Success Metrics (3–5 measurable, binary pass/fail criteria for MVP launch)
6. Recommended technical stack (deployable by 1–2 developers)

Rules:
- No features that aren't justified by the research above
- Every feature must have clear, testable acceptance criteria
- Stack must be deployable by a solo developer
- Be ruthlessly lean — better to ship less than to slip the timeline
```

---

## Step 3 — Create the Spec File (~10 min)

With the PRD in hand, create the spec file that feeds the pipeline.

### 3a. Initialize the project

```bash
./scripts/new-project.sh {your-product-slug}
```

This creates `project-specs/{your-product-slug}-setup.md` from the template.

### 3b. Fill in the spec

Open `project-specs/{your-product-slug}-setup.md` and populate it using the PRD output.

**Key rules:**
- Copy exact feature descriptions from the PRD — do not paraphrase
- Paste the Market Research and User Research summaries into the Reference Artifacts section
- Every "Core Feature" must have explicit acceptance criteria (must be testable by the QA agent)
- Success Criteria must be binary: PASS or FAIL, not "good UX" or "feels fast"

### 3c. Validate the spec

```bash
./tests/validate-spec.sh project-specs/{your-product-slug}-setup.md
```

Expected: `PASS: Spec file is valid.`

If it fails, add the missing sections before proceeding.

---

## Step 4 — Hand Off to the Pipeline

Once the spec is valid, open a Claude Code session in the **project directory** (where the code will be built) and run:

```
Please spawn an agents-orchestrator to execute complete development pipeline for
project-specs/{your-product-slug}-setup.md. Run autonomous workflow:
project-manager-senior → ArchitectUX → [Developer ↔ EvidenceQA task-by-task loop]
→ testing-reality-checker. Each task must pass QA before advancing.
```

The `agents-orchestrator` handles everything from here. See `strategy/claude-code/full-pipeline.md`
for what happens in each phase.

---

## Context Passing Rule

**Agents in Claude Code do not share memory.** Always paste the full raw output of the
previous agent into the next agent's prompt. Do not summarize. The accuracy of each
downstream agent depends entirely on the completeness of what you paste.
