---
name: tool-intelligence
description: Single-entry intake, discovery, research, comparison, evaluation, documentation, and registry workflow for tools, agent skills, MCP servers, plugins, connectors, APIs, and AI coding environments. Use when the user asks what tool or skill to use, how to solve a problem with a tool, how to invoke a skill, or asks to evaluate/install a specific tool. Automatically delegates open-ended Agent Skill discovery to `find-skills` (read-only), skips `find-skills` when a specific tool is named, and never installs, connects, authorizes, publishes, or alters global configuration unless separately approved.
---

# Tool Intelligence

## Purpose

Act as the project's single-entry intake, research, evaluation, and registry workflow for tools. Support natural-language requests, automatically coordinate `find-skills` for open-ended skill discovery, and route verified results into the shared workspace so Antigravity, Claude Code, and Codex can reuse them.

## Central ledger location

The central tool-management ledger (`GOVERNANCE.md`, `registry/`, `records/`, `decisions/`, `work-items/`, `templates/`) lives at `D:\tool-management-multirunner`. When this Skill is invoked from any other project, read and update the ledger at that absolute path, not in the current project. Per `DEC-20261215-02`, approved Skills have ONE physical copy in `C:\Users\Henry\.agents\skills\` (shared by Antigravity and Codex; Claude Code reaches it via a 0-byte junction in `C:\Users\Henry\.claude\skills\`) and Antigravity plugins have ONE copy in `C:\Users\Henry\.gemini\config\plugins\`.

## Start every task

1. Read `D:\tool-management-multirunner\GOVERNANCE.md` (or `GOVERNANCE.md` when the workspace is the ledger itself).
2. Identify the task type: `discover`, `research`, `compare`, `usage-guide`, `evaluate`, `decision`, `registry-update`, or `closeout`.
3. Search `registry/tools.json` and `records/` for an existing ID/name before creating a duplicate.
4. Load only relevant module docs and existing tool profiles. Do not read the entire repository unless asked.
5. Identify the active host (`Antigravity`, `Claude Code`, `Codex`, or unknown) and record it in the work item.

## Intake & two-branch routing (Single Entry Point)

Route every incoming request through one of two explicit branches:

1. **Branch 1 — Open-ended discovery ("what tool/skill can solve X?", "find a tool/skill for X"):**
   - First check `registry/tools.json` and `records/` to see if an approved/installed tool in this workspace already solves the need.
   - If the need calls for an Agent Skill (`SKILL.md`), invoke/follow **`find-skills`** (`shared/skills/find-skills/SKILL.md` or host copy) **in read-only mode** (`npx skills find` / `skills.sh` lookup) to gather community candidates. **Never** run `npx skills add`, `-g`, or `-y` during discovery.
   - If the need calls for a desktop app, MCP server, plugin, API, or web tool (outside `skills.sh`), search primary official sources directly without calling `find-skills`.
   - Quickly vet the top 2–3 candidates (source reputation, maintenance, 3-host compatibility, basic security/cost/risks) and present a concise comparison to the user **once** to choose and approve.
   - Only after the user explicitly selects an item and approves installation, proceed to deep verification, installation, global sync (if approved per `DEC-20261215-02`, run `python scripts/sync_skills.py --all-global` from the ledger), and profile/registry recording.
2. **Branch 2 — Named tool or explicit install request ("research Y", "install tool/skill Y"):**
   - **Skip `find-skills` completely.**
   - Proceed directly to primary-source verification, security/source inspection, compatibility analysis, and scope confirmation.
   - Present the exact install scope and ask for explicit approval (unless already explicitly approved in the current request), then install, sync, document, and run checks.

## Research and verification

1. Prefer primary sources: official product docs, official repository, changelog/release notes, license and security documentation.
2. Verify current version, maintenance/activity, supported platforms, dependencies, pricing/limits, auth/permissions, and data handling where relevant.
3. Distinguish claims from tests: use `verified`, `reported`, `inferred`, or `unknown`.
4. If an item cannot be verified, state exactly what remains unknown. Never invent commands, install paths, pricing, compatibility, or invocation syntax.
5. Compare with tools already in the registry before recommending another dependency.
6. For every Skill, include invocation guidance separately for Antigravity, Claude Code, and Codex. Use only confirmed host-specific syntax.

## Recommend before installation

Provide:
- concise description and problem solved;
- best-fit use cases and non-use cases;
- compatibility matrix for the three agents;
- setup prerequisites and indicative costs (with date/source);
- security/privacy implications;
- alternatives and trade-offs;
- recommendation with confidence and evidence;
- explicit statement that no installation or connection was performed.

## Permissions

Research and prepare a plan by default. Stop and ask for explicit approval before installing/updating/removing software or skills, enabling MCPs/plugins, logging in, granting scopes, changing global settings, writing secrets, publishing, pushing, or deleting data. A request to research or evaluate is not installation permission.

## Write results

- New/updated tool profile: use `templates/tool-profile.md` and save under `records/tools/<tool-id>.md`.
- Research report: use `templates/research-report.md` and save under `records/research/<work-item-id>.md`.
- Decision: use `templates/decision-record.md` and save under `decisions/<decision-id>.md`.
- Work item: use `templates/work-item.md` and save under `work-items/<work-item-id>.md`.
- Update `registry/tools.json` only when a structured record exists and its status/evidence are clear.
- Keep the registry index short; detailed facts belong in records.
- When writing Skill profiles, complete `templates/skill-usage-guide.md`.

## Closeout

1. Summarize findings and evidence.
2. Record user decision exactly; do not infer approval.
3. Update tool profile and registry if appropriate.
4. Run `python3 evals/run_checks.py`.
5. Mark a work item `archive-ready` only when its report, references, profile, registry state, and decision are consistent.
6. Never delete a chat, session, work item, report, or tool profile. Only tell the user when a conversation may be safely removed manually; preserve repository records.

## Response format

Use concise Vietnamese unless the user requests another language. For a tool study, include: `Tóm tắt`, `Khả năng đã xác minh`, `Tương thích`, `Cách gọi/sử dụng`, `Rủi ro/giới hạn`, `So sánh/đề xuất`, `Trạng thái & bước tiếp theo`, and `Nguồn`.
