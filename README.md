# Gatekeep — Human-in-the-Loop Firewall for AI Agents

> **Built for Flutter Hackathon 2.0 (GDGoC MITS Gwalior × Flutter Gwalior)**  
> Built end-to-end with **Flutter**, **Serverpod 4.2**, **PostgreSQL**, and **Serverpod Cloud**.

AI agents can now query databases, issue payment refunds, send emails, and trigger production deployments. **Gatekeep** sits between autonomous AI agents and real-world tools — automatically allowing safe calls, blocking destructive ones, holding high-risk calls open until a human clicks **Approve** or **Deny** live in the Flutter app, expiring unanswered requests reliably via **Serverpod FutureCalls**, and recording every decision in an **append-only, hash-chained, tamper-evident audit trail**.

---

## Architecture

```text
AI Agent / demo/rogue_agent.py / In-App Simulator
        │
        │  POST /gate/v1/actions   (Header: X-Agent-Key)
        │  GET  /gate/v1/actions/:id
        │  GET  /gate/v1/health
        ▼
┌──────────────────────────────────────────────────────────┐
│                 Gatekeep Server (Serverpod 4.2)          │
│                                                          │
│  Custom HTTP Web Routes (Relic, port 8082 / Cloud web)   │
│   ├── /gate/v1/actions         → GateActionRoute         │
│   ├── /gate/v1/actions/:id     → GateActionStatusRoute   │
│   ├── /gate/v1/health          → GateHealthRoute         │
│   ├── /assets/assets/config.json → AppConfigRoute        │
│   └── /                        → FlutterRoute (web/app)  │
│                                                          │
│  Core Engine                                             │
│   ├── PolicyEngine    (wildcards, keywords, ₹ threshold) │
│   ├── AuditService    (SHA-256 hash chain + verifyChain) │
│   ├── AgentKeyService (SHA-256 hashed keys, show-once)   │
│   ├── GateCoordinator (Completer hold + stream pub/sub)  │
│   └── ExpireRequestFutureCall (persistent DB timer!)     │
│                                                          │
│  Typed RPC + Streaming Endpoint (port 8080 / Cloud api)  │
│   ├── ApprovalEndpoint (requireLogin = true)             │
│   │    • watchRequests() → live WebSocket Stream         │
│   │    • decide(), listPending(), listRequests()         │
│   │    • listAudit(), verifyAuditChain()                 │
│   │    • Policy CRUD & Agent API Key management          │
│   │    • simulateAction() (in-app demo for judges)       │
│   └── EmailIdpEndpoint / JwtRefreshEndpoint              │
│                                                          │
│  PostgreSQL (Docker locally / Serverpod Cloud prod)      │
│   └── agent_key, policy, action_request, audit_entry     │
└──────────────────────────────────────────────────────────┘
        ▲
        │  Typed RPC + Live WebSocket Stream (gatekeep_client)
        ▼
┌──────────────────────────────────────────────────────────┐
│           Gatekeep Flutter App (Web + Mobile)            │
│   Login  •  Approval Queue  •  Simulator  •  Audit Chain │
│   Policies & Agent API Keys  •  Responsive Dark Console  │
└──────────────────────────────────────────────────────────┘
```

---

## Key Features

- **Deterministic Policy Engine (`PolicyEngine`)**: Wildcard tool matching (`sql.*`, `*.send_email`), case-insensitive keyword detection (`DROP`, `TRUNCATE`, `DELETE`, `prod`), INR amount threshold extraction (`> ₹1,000`), transparent 0–100 risk scoring, and human-readable summaries. Fail-safe defaults to human approval for unknown tools.
- **Agent HTTP Gateway (`/gate/v1/actions`)**: Holds the agent's HTTP connection open until a human clicks **Approve** (`200`), **Deny** (`403`), or the timer expires (`408`). Also supports async polling via `mode: "async"` + `GET /gate/v1/actions/:id`.
- **Real-Time Approval Cards**: Serverpod streaming endpoint + `session.messages` pushes new requests and status updates live to desktop and mobile browsers — no refresh needed.
- **Crash-Safe Auto-Reject Timers (`FutureCall`)**: Pending requests schedule a PostgreSQL-persisted `ExpireRequestFutureCall`. Even if you restart the server mid-countdown, the request still expires!
- **Append-Only, Tamper-Evident Audit Log**: Every event stores `entryHash = SHA-256(previousHash | requestId | eventType | actor | detailJson | timestampMs)`. No update or delete endpoints exist. Click **Verify Integrity** in the app to recompute the entire chain.
- **Built-In Auth + Agent Key Security**:
  - Operators sign in with Serverpod's Email Auth IDP (JWT tokens).
  - Agents authenticate separately with `X-Agent-Key`; raw keys are **never stored** in PostgreSQL (only SHA-256 hashes, with `scope=serverOnly` on `keyHash`).
- **Judge-Friendly In-App Simulator**: One-click buttons for *Safe Read*, *Risky Refund ₹25,000*, *Drop Orders Table*, *Delete Users*, *External Email*, and *Prod Deploy* — plus a Custom Action Builder.

---

## Serverpod Features Used

1. **Models & ORM (`.spy.yaml`)** — `AgentKey`, `Policy`, `ActionRequest`, `AuditEntry`, enums, DTOs, `scope=serverOnly`, and serializable exceptions.
2. **PostgreSQL Migrations** — versioned SQL schema created via `serverpod create-migration`.
3. **Endpoints** — type-safe client/server RPC (`ApprovalEndpoint`).
4. **Streaming Endpoints + Server Events** — `watchRequests()` backed by `session.messages.createStream<ActionEvent>()`.
5. **FutureCalls** — persistent `ExpireRequestFutureCall` with `callWithDelay` and cancellation on human decision.
6. **Custom Web Routes (Relic)** — `POST /gate/v1/actions`, `GET /gate/v1/actions/:id`, `GET /gate/v1/health`, plus CORS middleware.
7. **Authentication (`serverpod_auth_idp`)** — JWT-backed Email/Password login protecting all dashboard endpoints.
8. **Flutter Web Hosting & Serverpod Cloud** — `FlutterRoute` serves the compiled web app directly from the server, deployed via `scloud`.

---

## Default Hackathon Demo Credentials

> Seeded automatically on first server startup (`SeedService`). Change or revoke in production.

- **Operator Email:** `admin@gatekeep.dev`
- **Operator Password:** `Gatekeep@2026`
- **Demo Agent API Key (`X-Agent-Key`):** `gk_demo_rogue_agent_2026` (agent: `billing-bot`)

---

## Quick Start (Local Development)

### Prerequisites
- Flutter SDK (Dart included)
- Docker Desktop (running)
- Serverpod CLI: `dart pub global activate serverpod_cli`
- Serverpod Cloud CLI: `dart pub global activate serverpod_cloud_cli`

### 1. Start PostgreSQL
```bash
cd gatekeep_server
docker compose up -d
```

### 2. Run the Server (applies migrations + seeds defaults)
```bash
cd gatekeep_server
dart run bin/main.dart --apply-migrations
```
- API Server: `http://localhost:8080`
- Web Server & Agent Gateway: `http://localhost:8082`

### 3. Run the Flutter App (new terminal)
```bash
cd gatekeep_flutter
flutter run -d chrome
```
Or open the root `gatekeep/` folder in VS Code and press **F5** using the preconfigured **`Gatekeep Fullstack (Server + Chrome)`** launch config!

### 4. Run the Rogue Agent Demo Script (optional terminal)
```bash
python demo/rogue_agent.py
# OR with Dart:
dart run demo/rogue_agent.dart
```

### 5. Run Unit Tests
```bash
cd gatekeep_server
dart test test/unit
```

---

## Deploying Live to Serverpod Cloud

```bash
# 1. Authenticate (one-time)
scloud auth login

# 2. Launch project from gatekeep_server/ (one-time — creates DB & secrets)
cd gatekeep_server
scloud launch

# 3. Build Flutter web app into gatekeep_server/web/app and deploy
serverpod run flutter_build
scloud deploy

# 4. Check status & live URLs
scloud deployment show
```

After deploying, test the live URL on your phone! You can also run the rogue agent script against your live Cloud URL:
```bash
python demo/rogue_agent.py --url https://YOUR_LIVE_CLOUD_URL --key gk_demo_rogue_agent_2026
```

---

## Project Structure

```text
gatekeep/
├── gatekeep_server/
│   ├── lib/
│   │   ├── server.dart                                # Routes, auth, FlutterRoute, startup seeding
│   │   └── src/
│   │       ├── auth/email_idp_endpoint.dart           # Password-based Email IDP
│   │       ├── endpoints/approval_endpoint.dart       # RPC + live Stream + Simulator + CRUD
│   │       ├── future_calls/expire_request_future_call.dart
│   │       ├── models/*.spy.yaml                      # Serverpod data models & enums
│   │       ├── services/
│   │       │   ├── agent_key_service.dart             # SHA-256 hashed API keys
│   │       │   ├── audit_service.dart                 # Hash-chained audit log + verifier
│   │       │   ├── gate_coordinator.dart              # Completer hold + pub/sub + FutureCall
│   │       │   ├── policy_engine.dart                 # Pure deterministic rule & risk engine
│   │       │   └── seed_service.dart                  # Seeds policies, demo key, admin user
│   │       └── web/routes/gate_routes.dart            # /gate/v1/* HTTP gateway + CORS
│   ├── migrations/                                    # PostgreSQL migrations
│   └── test/unit/                                     # PolicyEngine & AuditService unit tests
├── gatekeep_client/                                   # Auto-generated typed Dart client
├── gatekeep_flutter/
│   └── lib/
│       ├── client.dart                                # Dynamic Server URL switcher
│       ├── main.dart                                  # Auth gate & app bootstrap
│       ├── theme/gatekeep_theme.dart                  # Dark security-console theme
│       ├── widgets/status_widgets.dart                # Risk gauge, countdown, payload highlighter
│       └── screens/
│           ├── login_screen.dart                      # Hero pitch + email/password login
│           ├── home_shell.dart                        # Responsive sidebar/mobile nav + live stream
│           ├── queue_screen.dart                      # Animated approval cards
│           ├── simulator_screen.dart                  # One-click judge simulator + curl snippet
│           ├── audit_screen.dart                      # Filterable history + Verify Integrity
│           └── policies_keys_screen.dart              # Policy CRUD + show-once API keys
├── demo/
│   ├── rogue_agent.py                                 # Colorized Python demo agent
│   └── rogue_agent.dart                               # Colorized Dart demo agent
└── .vscode/launch.json                                # One-click VS Code F5 fullstack debug
```

---

## Known Limits (Honest Engineering Notes)

- **Single-instance connection waiting**: The HTTP long-poll hold uses an in-memory `Map<int, Completer<ActionRequest>>` in `GateCoordinator`. That works great on Serverpod Cloud's starter plan (single server instance). Scaling horizontally across multiple instances would require moving wake-up signaling to Redis pub/sub.
- **Audit trail wording**: Described accurately as *append-only, hash-chained, and tamper-evident* (a direct DB superuser could rewrite the entire chain from scratch unless anchored externally).
- **Seeded demo credentials**: `admin@gatekeep.dev` / `Gatekeep@2026` and `gk_demo_rogue_agent_2026` are intentionally seeded for frictionless hackathon judging. Rotate or disable them before any real production use.

---

## 90-Second Winning Demo Script

1. **(10s)** *"AI agents now have access to our databases and payment systems — and nothing stops a bad action before it runs. Meet Gatekeep."*
2. **(10s)** Click **Safe Read** in the Simulator (or run `python demo/rogue_agent.py`). The `SELECT` query passes immediately with `200 Auto-Allow`.
3. **(15s)** The agent attempts a **₹25,000 refund** (`stripe.refund`). A glowing amber/red card pops up **live** on screen with highlighted keywords, risk score, and countdown timer.
4. **(10s)** Click **Deny → Blocked by Human**. The terminal immediately prints `403 BLOCKED`.
5. **(10s)** Fire **DROP TABLE orders** — Gatekeep auto-blocks it immediately (`403`).
6. **(10s)** Open **Audit → Hash Chain** and click **Verify Integrity**. Green banner proves all SHA-256 links are intact.
7. **(15s)** Trigger **Delete Inactive Users**, restart the server mid-countdown, and watch the **Serverpod FutureCall** still expire it automatically!
8. **(10s)** *"Built with Flutter and Serverpod 4.2, deployed live on Serverpod Cloud."*
