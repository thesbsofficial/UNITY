# 8UNITY Master Build Roadmap

> **North Star:** Consolidate the SBS Media Hub, Admin Console, public site, and automation scripts into a *single*, remote-ready business operating system that you can trust from any device.
>
> We’ll operate in **small, auditable slices**. Every phase concludes with a review gate (demo + checklist) before we promote work to “locked”.

---

## 🔭 Phase Overview (Review at Each Milestone)

1. **Foundation Sync** – carve a fresh workspace, migrate only the proven artefacts, align environment variables, and verify the launcher/server/HTML triangle still boots.
2. **Unified Data Core** – design canonical JSON schemas, wrap them in hardened PowerShell APIs, and guarantee every module (inventory, CRM, orders, shipping, audit) speaks the same dialect.
3. **Unified Admin UI** – merge the Media Hub visual storytelling with the Console Admin power tools, keeping iPhone-first ergonomics and adding role-aware panels.
4. **Business Ops Layer** – orchestrate the daily workflows (customer intake → order → fulfilment → follow-up) with stock controls, status tracking, and export tooling.
5. **Public Site Pipeline** – feed the storefront and selling funnel from the same truth so catalogue, availability, and lead capture auto-update.
6. **Automation & QA** – backstop the system with backups, monitors, analytics, and reliability scripts so you aren’t firefighting.

Each phase is expanded into **micro-steps, artifacts, success criteria, and review prompts** below. We’ll halt after every block for your sign-off.

---

## ✅ Phase 1 – Foundation Sync

**Objective:** Establish a clean, reproducible base with zero legacy noise and a working local loop.

### Deliverables
- New workspace tree rooted in `SBS-UNIFIED-SYSTEM/`
- Single launcher script + matching PowerShell API server
- `.env.sample` capturing Cloudflare + future API credentials
- “Hello World” admin shell served from the unified stack

### Checklist
- [ ] **1.1 Folder lattice**
	- Create `/apps`, `/api`, `/public`, `/docs`, `/data`, `/scripts`, `/backups`, `/tools`, `/tests`
	- Drop `README.md` breadcrumbs into each top-level folder describing intended contents
- [ ] **1.2 Launcher migration**
	- Import `START-SBS-MEDIA-HUB.bat` (latest trusted version) → `/scripts`
	- Strip references to retired paths; convert hard-coded absolute paths to relative where safe
	- Annotate script with start/stop instructions + troubleshooting tips
- [ ] **1.3 API bootstrap**
	- Copy `api-server-minimal.ps1` → `/api`
	- Split configuration (port, host, rate-limits) from logic into `config.ps1`
	- Add `Invoke-WebRequest` dependency checks + friendly failure messages
- [ ] **1.4 Environment manifest**
	- Produce `/data/env/.gitignore`
	- Add `.env.sample` listing `CF_ACCOUNT_ID`, `CF_API_TOKEN`, future CRM keys, etc.
	- Document secure storage expectations (Windows Credential Manager / 1Password)
- [ ] **1.5 Smoke loop**
	- Launch via BAT → confirm API responds on expected port
	- Serve placeholder HTML page that calls `/api/health`
	- Capture log output + screenshot for the review note

### Review Gate
- Demo: run launcher, load placeholder admin page, show API health ping
- Provide: folder tree screenshot + log excerpt + `.env.sample`
- Approve/adjust before touching data models

---

## 📦 Phase 2 – Unified Data Core

**Objective:** Provide a battle-hardened, audit-friendly API layer that every client (admin UI, public site, scripts) can consume consistently.

### Deliverables
- JSON schema docs + validation scripts per domain
- Modular PowerShell services exposing CRUD + bulk ops
- Shared audit writer with diff snapshots
- Postman (or REST Client) collection for smoke testing endpoints

### Checklist
- [ ] **2.1 Schema blueprints**
	- Draft JSON Schema or TypeScript definitions for: `Item`, `Customer`, `Order`, `Shipment`, `AuditEntry`
	- Highlight required vs optional fields, enums, and cross-field constraints
	- Record size/index considerations (e.g., `itemId` uniqueness, `orderId` prefix strategy)
- [ ] **2.2 Data stores**
	- Create `/data/items.json`, `customers.json`, `orders.json`, `shipments.json`, `audit.json`
	- Write `Get-JsonData` / `Set-JsonData` helpers with file locks + retry logic
	- Include migration scaffolds for future database moves (notes, not code yet)
- [ ] **2.3 Validation layer**
	- Build `Validate-Item`, `Validate-Customer`, etc. (PowerShell functions)
	- Enforce business rules (e.g., `stockQuantity >= reservedQuantity`)
	- Add friendly validation error structures for UI consumption
- [ ] **2.4 REST endpoints**
	- `/items` (GET, POST, PATCH, DELETE, BULK)
	- `/customers` (GET list/detail, POST, PATCH)
	- `/orders` (create, update status, attach shipments)
	- `/shipping` (address book, label requests, tracking updates)
	- `/audit` (paginated, filter by entity)
- [ ] **2.5 Observability**
	- Append-only audit writer capturing actor, before/after diffs, reason
	- Structured logging (JSON lines) into `/logs/api-yyyy-mm-dd.log`
	- Metrics stub (request counts, error rates) for later dashboards
- [ ] **2.6 Sample data + tests**
	- Populate each store with 5–10 meaningful records (cover new, sold, reserved, etc.)
	- Write smoke tests (PowerShell Pester or REST Client) verifying CRUD + validation errors

### Review Gate
- Demo: cURL/Postman tour of each endpoint (happy path + validation failure)
- Provide: schema docs, sample payloads, test logs
- Approval triggers admin UI integration work

---

## 🎛️ Phase 3 – Unified Admin UI

**Objective:** Deliver a single admin “cockpit” that feels as smooth on an iPhone 13 as it does on a desktop ultrawide, combining creative browsing, operational controls, and diagnostics.

### Deliverables
- `apps/admin/` project (framework decision documented)
- Modularised components for grid, upload, CRM, orders, shipping, analytics
- Role-scoped navigation + quick actions
- Inspector panel (logs, db stats, API latency, feature toggles)

### Checklist
- [ ] **3.1 Stack decision + scaffold**
	- Evaluate Vanilla + HTMX vs Vite + React (or another minimal framework)
	- Document decision matrix (performance, maintainability, learning curve)
	- Scaffold project with linting, prettier/format rules, and dev server wiring to PowerShell API
- [ ] **3.2 Component ports**
	- Refactor Media Hub grid into reusable module (`InventoryGrid`, `ItemCard`, `ViewMoreController`)
	- Extract upload workflow (drop zone, smart naming, progress, error handling) into `UploadManager`
	- Split admin console widgets into micro-panels (Logs, Shortcuts, System Status, Backups)
- [ ] **3.3 State & data layer**
	- Centralise API calls with typed clients + retry/backoff
	- Add offline cache / optimistic UI guidelines (spec doc)
	- Wire inventory CRUD, customer search, order list, shipping tracker
- [ ] **3.4 UX polish**
	- Maintain iPhone safe-area paddings, 44px tap targets, accessible colour contrast
	- Introduce adaptive layouts (multi-pane on desktop, stacked cards on mobile)
	- Provide quick action palettes for power users (keyboard shortcuts)
- [ ] **3.5 Roles & permissions**
	- Define roles (Owner, Manager, Staff, Viewer)
	- Hide advanced modules for limited roles; log attempts
	- Add role switcher for demo/test
- [ ] **3.6 Diagnostics**
	- Embed inspector (API ping, queue backlog, SLO counters)
	- Surface audit log excerpts; link to Phase 2 audit endpoint
	- Provide “report issue” shortcut capturing console/log bundle

### Review Gate
- Demo: end-to-end inventory edit (create item → tag → update → audit view)
- Provide: UI walkthrough video/GIF, architecture notes, accessibility checklist
- Approval unlocks business workflow layer

---

## 💼 Phase 4 – Business Ops Layer

**Objective:** Replace WhatsApp threads and spreadsheets with a structured, auditable workflow from first contact to fulfilled order.

### Deliverables
- CRM workspace with timelines + reminders
- Order pipeline (draft → confirmed → paid → fulfilled → archived)
- Stock ledger with adjustments and audit trails
- Shipping centre with label templates + fulfilment dashboard
- Export/report engine (CSV, JSON, optional PDF summaries)

### Checklist
- [ ] **4.1 CRM nucleus**
	- Customer profile panels (contact info, preferred channel, tags)
	- Interaction timeline (notes, call logs, IG DMs summary)
	- Reminders + follow-up queue with notifications (email/SMS hooks documented)
- [ ] **4.2 Deal desk / orders**
	- Order builder that pulls from inventory (with availability checks)
	- Quote + payment status tracking (pending, deposit, paid, refunded)
	- Attach evidence (receipts, payment screenshots) with secure storage plan
- [ ] **4.3 Stock control**
	- Actions: reserve, release, sell, return, write-off
	- Live stock dashboard with thresholds + alerts
	- Bulk adjustments with preview → apply → undo, aligning with Phase 3 bulk tooling
- [ ] **4.4 Shipping hub**
	- Address book, postage tiers, packaging presets
	- Label generation (HTML → PDF) + pick/pack checklist
	- Tracking integration stubs (An Post, DPD, UPS) with API notes
- [ ] **4.5 Reporting/export**
	- Scheduled exports (daily sales, weekly stock, monthly customer value)
	- One-click CSV/JSON downloads, optionally zipped
	- Future: webhook integration notes for accounting platforms (Xero, QuickBooks)

### Review Gate
- Demo: create customer → book order → reserve stock → mark paid → generate label → export report
- Provide: flow diagram, screenshots, example exports, open questions
- Approval leads to public site integration

---

## 🌐 Phase 5 – Public Site Pipeline

**Objective:** Ensure the customer-facing site mirrors reality instantly, captures leads straight into the CRM, and stays fast + SEO-friendly.

### Deliverables
- `/public` bundle (catalogue, sell form, assets) driven by APIs
- Edge caching strategy (Cloudflare workers/pages notes)
- Schema.org + OpenGraph automation
- Lead capture tied to CRM

### Checklist
- [ ] **5.1 Asset migration**
	- Move `index.html`, `sell.html`, `styles.css`, images into `/public`
	- Purge unused assets; compress images; note responsive breakpoints
- [ ] **5.2 Data-driven catalogue**
	- Replace hard-coded sections with fetch to `/api/items?section=featured` etc.
	- Add graceful fallbacks (empty state, loading skeletons)
	- Introduce “live status” badges (available, reserved, sold)
- [ ] **5.3 Performance & caching**
	- Implement client-side cache invalidation (ETags/Last-Modified)
	- Plan server-side cache: Cloudflare Cache API or KV (document config)
	- Lighthouse performance and accessibility baseline report
- [ ] **5.4 Lead ingestion**
	- Wire “Sell to Us” form to `/api/customers/intake`
	- Add spam prevention (hCaptcha/Cloudflare Turnstile)
	- Provide admin notifications + CRM auto-tagging
- [ ] **5.5 SEO/metadata automation**
	- Generate sitemap.xml + RSS feed from inventory
	- Auto-update JSON-LD (LocalBusiness, OfferCatalog) with live data
	- Embed analytics hooks (privacy-conscious) for traffic insight

### Review Gate
- Demo: public site load, inventory update reflected in real time, lead submission hitting CRM
- Provide: performance report, metadata snippets, deployment notes
- Approval unlocks automation + QA hardening

---

## 🛡️ Phase 6 – Automation & QA

**Objective:** Put rails under the platform so that failures are rare, visible, and recoverable without a war room.

### Deliverables
- Backup + restore scripts (PowerShell + optional cloud sync)
- Health check endpoint + simple status board page
- Reporting dashboards drawing from audit + metrics logs
- Automated smoke/regression suite with run book
- Completed documentation set + handover checklist

### Checklist
- [ ] **6.1 Backups & recovery**
	- Nightly backup script (compress JSON stores + logs + config)
	- Retention policy (daily x7, weekly x4, monthly x6)
	- Restore drill documentation (step-by-step)
- [ ] **6.2 Health & alerting**
	- `/api/health` returning service summary (uptime, data freshness, queue depth)
	- Minimal status page (HTML) pulling from health endpoint
	- Alert plan (email/SMS) for critical failures
- [ ] **6.3 Dashboards**
	- Sales, stock, and customer activity visuals (could be simple charts in admin)
	- Exportable monthly KPI pack
	- Hooks for future BI tools (Notion, Google Data Studio, etc.)
- [ ] **6.4 Automation tests**
	- Smoke suite (Pester or Playwright) covering login, inventory CRUD, order flow, public site fetch
	- CI script (GitHub Actions or local PowerShell runner) to execute on demand
	- Record baseline run time + flake triage plan
- [ ] **6.5 Documentation & handover**
	- Update `/docs` (architecture, onboarding, troubleshooting, SLA)
	- Create “Day One” checklist and “Incident response” playbook
	- Schedule optional recorded walkthrough

### Review Gate
- Demo: run backup, restore to fresh folder, run smoke tests, show dashboards
- Provide: documentation index, automation logs, incident playbook
- Approval marks 8UNITY as production-ready

---

## 🔁 Working Rhythm

1. **Select the next unchecked task** (unless we mutually reprioritise).
2. Create/update the related folder, write code/docs/tests, capture artefacts.
3. Document progress directly in this README (date, summary, evidence links) under each item.
4. Submit for review → iterate on feedback → only then tick the checkbox.

> Add inline callouts like `> HOLD – waiting on decision`, `> QUESTION – need input`, or `> APPROVED – ready to lock`. This file is our living command centre.
