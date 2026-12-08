# Project Map

<!-- Concise navigation and verified operating context (AGENTS.md "Working documents" > "Project map").
     Link to sources instead of copying them. Mark anything not yet checked as "unverified" or "Not specified".
     The agent fills this in progressively; delete these comments once the sections have real content. -->

## Purpose
Not specified
<!-- What the project does, current focus, non-goals. Cite the source (user, date) of each statement. -->

## Workspace
- Root: Not specified
- Repositories / Git: Not specified
  <!-- remote URL, default branch, whether Git is used at all (verified with `git rev-parse`). -->

### Structure
| Path | Role |
|---|---|
| `AGENTS.md` | Agent rules plus a project-specific information section |
| `documents/` | Working documents (this file, plan index, issues, decisions) |
| `documents/tasks/` | One file per task (`TASK-00N.md`); index in [plan.md](plan.md) |
| `.pi/agents/` | Optional project subagents (`reviewer.md`, `reviewer-deep.md`); see [Agent tooling](#agent-tooling) |
<!-- Add one row per important directory or file: source code, configs, data, scripts, results. -->

## Authoritative documentation and contracts
Not specified
<!-- Specs, API schemas, style guides. State why each is authoritative (explicit designation by whom, date). Mark historical/superseded ones. -->

## Environment
Not specified
<!-- Machine/host, OS, container, runtime versions, GPU, how to get a shell. Verified date per item. -->

## Setup, build, test and diagnostics
| Purpose | Command | Where to run | Status |
|---|---|---|---|
| Setup | Not specified | | not run |
| Build | Not specified | | not run |
| Tests | Not specified | | not run |
<!-- Status: inspected / executed (date, result). No credentials. -->

## Code style
Not specified
<!-- Approved style guidance (with source), or "Observations pending confirmation" with concrete examples. -->

## Agent tooling
- Working documents: [plan](plan.md), [issues](issues.md), [decisions](decisions.md), [tasks/](tasks/).
- Optional reviewer subagents: `.pi/agents/reviewer.md`, `.pi/agents/reviewer-deep.md` (need the pi subagent extension in `~/.pi/agent/extensions/subagent/`). Not specified whether used in this project.
