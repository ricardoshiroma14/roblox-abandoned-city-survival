# Architecture Decisions - MANDATORY COMPLIANCE

**Effective:** March 15, 2026  
**Enforced by:** Alfred

---

## ⚠️ CRITICAL RULES - READ BEFORE ANY ACTION

### AD-001: Supabase is SSOT for Structured Data
**Rule:** All structured dashboard data lives in Supabase. Agents write DIRECTLY to Supabase, NEVER to markdown files.

**What this means:**
- ✅ Tasks → `tasks` table in Dashboard Supabase
- ✅ Goals → `goals` table in Dashboard Supabase  
- ✅ Status → Supabase tables (not markdown)
- ✅ Metrics → Supabase tables (not markdown)

**Dashboard Supabase:** `svzxulvfptlwiycpwnmt.supabase.co`

**Tables:**
- `tasks`, `goals`, `activity_log` (Alfred)
- `content_ideas`, `newsletter_metrics` (Atlas)
- `sprints`, `releases`, `decisions` (CRM)
- `shopping_items`, `trips`, `maintenance_items`, `kid_events` (Family)
- `game_projects`, `features`, `bugs` (Roblox)

---

### AD-002: Dashboard Platform Independence
**Rule:** Dashboard is COMPLETELY INDEPENDENT from CRM app.

**Dashboard (THIS SYSTEM):**
- Supabase: `svzxulvfptlwiycpwnmt` (Open Brain)
- Vercel: `openclaw-dashboard`
- Domain: `openclaw-dashboard-ricardo-shiromas-projects.vercel.app`

**CRM App (SEPARATE):**
- Supabase: `ejrzzxpwubuoublejjaf` (Personal_CRM)
- Vercel: `personal-crm-web-nxjo`
- Domain: `crm.contextualintel.com`

**NEVER mix these systems.**

---

### AD-003: Google Drive = Narrative Documents ONLY
**Rule:** Google Drive is ONLY for PRDs, articles, documentation. NO status tracking in Drive.

**Drive is for:**
- ✅ PRDs and specifications
- ✅ Article drafts
- ✅ Documentation

**Drive is NOT for:**
- ❌ Status tracking
- ❌ Kanban boards
- ❌ Task management
- ❌ Execution state

---

### AD-004: Open Brain = Memory/Knowledge Layer
**Rule:** Open Brain (via MCP) is for unstructured context, decisions, thoughts. Dashboard reads ONLY from its own Supabase for structured data.

**Unstructured data (Open Brain MCP):**
- Decisions and rationale
- Thoughts and context
- Agent memory
- Knowledge base

**Structured data (Dashboard Supabase):**
- Tasks, goals, metrics
- Sprints, releases
- Shopping lists, events
- Game projects, bugs

**Open Brain MCP:** `https://svzxulvfptlwiycpwnmt.supabase.co/functions/v1/open-brain-mcp`

---

### AD-005: Archive Retired Artifacts
**Rule:** Retired markdown status docs, Kanban sheets must be ARCHIVED, not deleted.

**Archived:**
- `pat-crm-ssot/01_Status_Dashboard.md` → `archive/`
- `pat-crm-ssot/02_Backlog.md` → `archive/`
- `pat-crm-ssot/03_Release_Notes_(Rolling).md` → `archive/`
- `pat-crm-ssot/04_Decision_Log.md` → `archive/`
- Google Sheets Kanban references

**DO NOT update archived files.**

---

## Agent Workflow

### When Writing Structured Data (Tasks, Goals, Status)
1. Connect to Dashboard Supabase (`svzxulvfptlwiycpwnmt`)
2. Write to appropriate table
3. NEVER write to markdown files

### When Writing Unstructured Data (Decisions, Thoughts)
1. Use Open Brain MCP
2. Function: `capture_thought`
3. Include context and rationale

### When Writing Narrative Documents
1. Use Google Drive
2. Location: `Mission Control/` or appropriate folder
3. Only PRDs, articles, documentation

---

## Compliance Checklist

Before any action, verify:
- [ ] Am I writing to the correct system (Supabase/Open Brain/Drive)?
- [ ] Is this structured data going to Supabase?
- [ ] Am I NOT updating archived markdown files?
- [ ] Am I NOT mixing Dashboard and CRM systems?

---

## Dashboard URL

**https://openclaw-dashboard-ricardo-shiromas-projects.vercel.app**

---

**Last Updated:** March 15, 2026  
**Document:** ARCHITECTURE_DECISIONS.md