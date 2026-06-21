# CityPulse — AI-Triaged Civic Issue Resolution & Open Innovation Platform

## 1. Project Name
**CityPulse: Smart Civic Pulse for Citizen-Powered Cities**

*(Tagline: "Report it. Track it. Trust it.")*

## 2. Team Details
*(Fill in before submission)*

| Role | Name | Responsibility |
|---|---|---|
| Team Lead / Full-stack | — | Frontend (React/Next.js) + integration |
| Backend / AI Engineer | — | Node.js/Python API, Claude/ML classification logic |
| Blockchain Engineer | — | Audit-trail smart contract, ledger verification |
| Design / Demo Lead | — | UI/UX, pitch deck, demo video, Q&A prep |

> Judges weight "team contribution clarity" — keep a shared commit log per member so contributions are easy to verify and not misrepresented.

## 3. Problem Statement

Indian municipal corporations (including ULBs under the Smart Cities Mission) receive civic complaints — potholes, garbage overflow, broken streetlights, water leakage, illegal dumping — through fragmented channels: phone calls, paper forms, WhatsApp groups, or disconnected apps. This causes three compounding failures:

1. **No triage** — every complaint is treated with equal urgency, so a burst water pipe waits in the same queue as a flickering streetlight.
2. **No accountability** — citizens have no way to verify whether a "resolved" status is genuine, leading to trust erosion and repeated complaints.
3. **No channel for citizen-driven solutions** — civic bodies rarely have a structured way to *crowdsource* improvement ideas from the people who actually live with the problem, leaving "open innovation" untapped.

Existing single-purpose apps solve at most one of these. None of them combine **AI-based triage**, **tamper-evident resolution tracking**, and **structured citizen co-innovation** in one workflow.

**How might we build a platform that lets citizens report civic issues, have them intelligently triaged and routed, give municipal staff a productivity-focused resolution workflow, and give the public a verifiable, tamper-evident record of what was actually fixed — while also creating a structured channel for citizens to propose and vote on city improvement ideas?**

This single statement deliberately spans all three given themes:
- **Smart Cities** → real-time civic issue reporting, geolocation, AI-based routing.
- **Open Innovation** → public idea board where citizens propose and upvote improvements (e.g., new bus stop, park redesign), crowdsourcing city innovation instead of relying only on internal planning.
- **Productivity Tools** → a staff-facing ops dashboard with priority queues, workload distribution, and resolution-time analytics — i.e., a productivity tool for government teams.

## 4. Why This Problem Statement Maximizes Win Probability

| Judging criterion | How CityPulse scores |
|---|---|
| **Relevance to theme(s)** | Cleanly hits all 3 themes instead of forcing one — most teams will only address one theme, this addresses all three coherently under one product, not three bolted-together features. |
| **Technical depth** | Genuinely uses AI/ML (real-time classification), a cryptographic audit trail (genuine hash-chaining, verifiable on stage), and a multi-actor system (citizen + staff + public) — not a CRUD app. |
| **Feasibility in 24–36 hrs** | Every component has a fast path: AI via a hosted LLM/API call (no model training needed), blockchain via a lightweight smart contract on a testnet (or a verifiable hash-chain if time is short), frontend via component libraries. Demoable end-to-end well before the deadline. |
| **Real-world applicability** | Maps directly onto India's Smart Cities Mission / municipal helpline pain points — judges can place it immediately, no explanation needed. |
| **Social impact narrative** | Civic trust + transparency + citizen participation is an easy, compelling 90-second pitch. |
| **Demo-ability** | Visual, fast, and satisfying on stage: submit a complaint → watch AI classify it live → watch it move through a dashboard → watch a tamper-evident "stamp" get generated. Strong live-demo moments are what tip close judging decisions. |

## 5. Solution Description

### Core user flows
1. **Citizen reports an issue** (title, description, category hint, location, optional photo) via a web/mobile form.
2. **AI triage layer** classifies the report in real time: category, urgency score (1–5), suggested department, and a one-line summary for staff — using a hosted LLM (or a lightweight pretrained image-classification model if photo-based triage is included).
3. **Staff productivity dashboard** auto-sorts the queue by urgency, shows per-officer workload, average resolution time, and lets staff change status (Open → In Progress → Resolved).
4. **Tamper-evident resolution ledger**: every status change is cryptographically chained (hash of previous block + this event), so the public can verify a "Resolved" claim wasn't quietly edited after the fact — a lightweight, demoable stand-in for a full blockchain audit log (with a real smart-contract version as a stretch goal).
5. **Open Innovation idea board**: citizens submit improvement ideas (not complaints — proposals), the community upvotes them, and the most-upvoted ideas surface for municipal review — a structured crowdsourcing channel.
6. **Public transparency view**: anyone can see aggregate stats (issues resolved this month, average resolution time per ward, top-voted citizen ideas) — reinforcing the "open" and "trust" narrative.

### Recommended tech stack (from your allowed list)
| Layer | Choice | Why |
|---|---|---|
| Frontend | **React** (or Next.js if you want SSR + easy deployment to Vercel) | Fast component iteration, huge ecosystem for hackathon speed |
| Mobile (stretch) | **Flutter** | One codebase demo on a phone for the "citizen" side, if a member knows Dart |
| Backend / API | **Node.js (Express)** or **Python (FastAPI)** | FastAPI is convenient if your AI/ML logic lives in Python; Node if your whole team is JS-first |
| AI/ML | **Pretrained LLM via API** for text triage (category/urgency/routing) + optionally a **pretrained vision model** (e.g., a lightweight image classifier) for photo-based pothole/garbage detection | No training time needed — classification quality is "free" |
| Blockchain | **Solidity smart contract on a public testnet (Polygon Amoy / Sepolia)** via Hardhat + ethers.js, OR a client-side SHA-256 hash-chain if blockchain infra time runs short | Gives you a genuine, verifiable audit trail either way — be explicit in your deck about which one you used |
| Cloud | **Firebase / Vercel / Render / AWS free tier** | Fast, free, reliable deploys for a live demo URL |
| Storage | Firestore / Supabase / a simple Postgres instance | Real-time updates make the live triage demo feel alive |

### What I've built for you right now
Below this document you'll get:
1. A **working interactive prototype** (single-file web app) implementing the full flow above — citizen reporting, live AI classification, staff dashboard with productivity analytics, a real cryptographically-verifiable resolution ledger, and the idea board — so you can see and test the concept end-to-end immediately.
2. A **starter Solidity smart contract** for the production blockchain audit trail, ready to deploy on a testnet with Hardhat if your team wants the "real blockchain" stretch goal for extra technical-depth points.
3. An **architecture diagram** you can drop straight into your pitch deck.

### Suggested 24–36 hour build timeline (team of 3–4)
- **Hrs 0–3**: Finalize scope, wireframes, repo + branch structure, get AI API key + testnet faucet funds.
- **Hrs 3–10**: Citizen reporting form + backend intake API + database schema.
- **Hrs 10–18**: AI triage integration; staff dashboard skeleton with live queue.
- **Hrs 18–26**: Resolution ledger (hash-chain or smart contract) + idea board + upvoting.
- **Hrs 26–32**: Productivity analytics, polish UI, deploy to a public URL.
- **Hrs 32–36**: Record 2–5 min demo video, build pitch deck, rehearse 5-min demo + 3-min Q&A, push final GitHub repo with clear commit history per member.

### Honesty checklist before you submit (maps to the "Not Allowed" rules)
- [ ] All code in the repo was written during the hackathon window — no reused prior project code.
- [ ] AI classification calls are live, not mocked with hardcoded responses, in your final demo.
- [ ] If you ship the hash-chain version instead of a deployed smart contract, say so explicitly in the deck — don't imply it's on-chain if it isn't.
- [ ] Commit history reflects actual per-member contribution.
- [ ] Any third-party assets (icons, fonts, images) are open-source/CC-licensed with attribution in the README.
