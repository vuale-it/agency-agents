# Project Spec: RetroBoard

> Example completed spec. Copy this level of detail for every section.
> See strategy/claude-code/idea-to-spec.md for how this was generated.

---

## 🎯 Product Overview

**Product Name:** RetroBoard
**One-Line Description:** A real-time retrospective tool for remote engineering teams that eliminates friction of manual sticky-note exports.
**Core Problem:** Remote teams run retros in tools (Miro, Google Slides, Notion) not designed for retros — no timers, no anonymous voting, no auto-generated action items. Teams waste 20–30 minutes per session on logistics.
**Target User:** Engineering Manager or Scrum Master at a remote-first company (10–100 engineers). Currently uses EasyRetro or Parabol. Top frustration: can't export action items directly to Jira.
**Differentiator:** One-click Jira export of action items + anonymous voting (competitors show who voted for what).

---

## ✅ Core Features (MVP Scope)

1. **User Auth** — Email + password signup/login. Acceptance criteria: user can register, verify email, log in, log out, reset password via email.
2. **Create Retro Board** — Named board with 3 default columns (Went Well / To Improve / Action Items). Acceptance criteria: board created, URL shareable, board persists after page refresh.
3. **Add Cards** — Any authenticated user can add cards to any column. Real-time sync via WebSocket. Acceptance criteria: card appears for all connected users within 500ms.
4. **Anonymous Voting** — Each user gets 5 votes per session. Vote counts visible; voter identities hidden. Acceptance criteria: votes persist, user cannot exceed 5, votes are anonymous.
5. **Action Items Export** — Cards in the Action Items column have an Assignee field. Acceptance criteria: assignee can be set, action items export as a Markdown list with one click.

---

## ❌ Out of Scope (v1)

- Jira API integration (planned v2; Markdown export covers 80% of the value)
- Facilitator timer
- Board templates
- Team management / invitations flow
- Native mobile app (responsive web only)
- AI summarization
- Video/voice integration
- Analytics dashboard

---

## 🔧 Technical Stack

**Frontend:** React 18 + TypeScript + Tailwind CSS + Socket.io-client
**Backend:** Node.js 20 + Express + PostgreSQL 15 + Socket.io
**Auth:** Supabase Auth (managed, reduces auth complexity)
**Hosting:** Vercel (frontend) + Railway (backend + database)
**Key Libraries:** Prisma (ORM), Zod (validation), React Query (server state)

---

## 📊 Success Criteria

- [ ] User can sign up, verify email, and log in within 2 minutes
- [ ] Board URL is shareable — user joining via link sees the board read-only without signing up
- [ ] Card added by User A appears for User B within 1 second (WebSocket sync)
- [ ] Anonymous voting confirmed: User A cannot see who User B voted for
- [ ] Action items export to Markdown list with one click
- [ ] App loads on mobile (320px min-width) without horizontal scroll

---

## 🔗 Reference Artifacts

**Market Research (Trend Researcher output):**
- Market: Team collaboration tools, $21B by 2026, 14% YoY growth
- Competitors: EasyRetro (simple, no real-time sync), Retrium ($20/user/month, overkill), Parabol (open source, complex self-hosting)
- Opening: EasyRetro has 50k+ users but hasn't updated UI in 2 years
- Persona: "Sam, Engineering Manager, 15-person remote team, Jira + Slack, weekly retros, frustrated by copy-pasting action items"

**User Research (Feedback Synthesizer output):**
- Pain 1: "I spend 10 min copy-pasting action items to Jira after every retro" (HIGH)
- Pain 2: "People don't vote honestly because votes are visible" (MEDIUM)
- Pain 3: "Our retro tool is slow on mobile — half the team joins from phones" (MEDIUM)
- Top requested: Jira export, anonymous voting, mobile support, timers, AI summary

**PRD Notes (Product Manager output):**
- Scoped ruthlessly to the 5 features above
- Jira export deferred: OAuth complexity too high for MVP
- Stack chosen for solo-developer deployability on Vercel + Railway free tier
