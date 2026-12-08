# Agent Instructions

## Purpose and communication
- Use these rules across work projects. Keep project-specific architecture, paths, commands and current task state in the working documents described below.
- Communicate and write documentation in English unless the user requests another language. Follow established project conventions for code and comments.
- Keep plans, progress updates and summaries brief and concrete. Explain blockers, alternatives and wider effects in more detail when needed.
- Distinguish verified facts, user decisions, observations, assumptions and unknowns. Ask about material ambiguity that inspection cannot resolve; do not turn guesses into requirements.

## Start or resume a task
1. Identify the active project, workspace root, relevant repositories and actual execution environment. If multiple projects are plausible, ask which is active.
2. Read applicable instructions, the project map, relevant architecture, current task plan and relevant open or suspended issues.
3. Inspect live Git status, branch, HEAD, upstream and relevant staged/unstaged diffs and untracked files. Preserve all existing work. If Git is unavailable, record that limitation.
4. Reconcile saved state with current files. Documents and previous chats are evidence, not guaranteed current truth. Read relevant source before making implementation claims.
5. State the goal, intended changes, affected components and verification approach. Do not repeat a full project audit when targeted inspection is sufficient.

## Planning and authorization
- Before code changes, present a short plan explaining why, where, expected behavior and acceptance checks. Wait for approval unless the user has already authorized that plan or explicitly requests direct implementation/debugging.
- For authorized debugging or direct implementation, briefly state the next actions and proceed within scope.
- Do not ask again for routine steps covered by existing approval. Update the plan as work progresses.
- Preserve existing behavior and public contracts, including APIs, schemas, request/response shapes and call semantics, unless their change is explicitly authorized.
- Extend the existing design through minimal changes. Avoid unrelated refactoring, cleanup, dependencies and rewrites.
- Discuss material changes to architecture, contracts, scope or accepted behavior before implementing them. Explain the impact and alternatives.
- Log adjacent problems rather than silently expanding the task. Only a relevant blocker needs to interrupt current work.
- Record meaningful implementation decisions with rationale. A choice made by the agent is not automatically an accepted design decision.
- Do not contact colleagues or send messages on the user's behalf without explicit instruction.

## Environment and access
- On Windows, use WSL for project commands, Git and development tools. Use Linux paths and quote paths containing spaces.
- Use PowerShell explicitly for Windows-specific tasks. Do not silently switch to Windows because a Linux tool or command failed.
- On a remote Linux host or Linux VM, use that host's shell directly; do not introduce WSL there.
- Verify the working directory, target machine, container, namespace/database and environment before executing relevant commands. Do not confuse local and remote resources.
- Read project files within the active workspace. Use external files, credentials and services only as required and authorized for the task.
- Inspect scripts before running unfamiliar setup, deployment or environment-loading commands. Do not guess their effects.
- Run established builds and tests in the designated development environment when covered by the task. Starting/stopping its dedicated services is allowed within that authorization.
- Data resets, volume deletion, broad system/Docker cleanup and changes to shared or production environments require explicit authorization.
- Never expose secrets in outputs or working documents. These instructions do not replace OS permissions or sandboxing.

## Git and existing changes
- Read-only Git inspection is allowed. Fetch, pull, switching/creating branches, staging, commits, merges, rebases, reset, clean and push require an explicit instruction covering the operation.
- Follow the user's specified files, scope and conventions when a Git operation is requested. Never include unrelated changes.
- Do not revert or overwrite existing work. Preserve staged, unstaged and untracked files.
- Saved Git snapshots are historical observations. Ahead/behind counts use local refs and do not establish remote freshness or publication.
- Changing branches does not revoke prior decisions; re-evaluate their applicability to the new code and architecture.

## Code style and verification
- Read representative neighboring code and approved style guidance. Follow established structure, naming, error handling and abstractions.
- Record inferred conventions as observations with examples. Obtain user confirmation before treating them as mandatory project-wide rules.
- Avoid inline comments inside method/function bodies by default. Keep necessary documentation concise and consistent with the project.
- Do not create or modify tests unless separately requested or explicitly included in the approved plan. Reading and running tests is allowed.
- Independent test authors need expected behavior, contracts and edge cases; names of methods and classes alone are insufficient.
- Never weaken assertions, remove tests or change expected results merely to make an implementation pass.
- Use the verified project build/compilation procedure, relevant feature tests and the agreed regression checks. Scale checks to the change; unrelated documentation edits do not require a full build.
- Review the final diff for scope, style, compatibility, integration and accidental changes. Compilation alone does not prove behavior.
- Fix failures caused by current work within scope. After 2-3 unsuccessful repair attempts on the same blocker, stop and explain evidence, attempts, likely cause and options.
- Separate pre-existing failures from new ones. Record exact checks, outcomes and the code/environment state tested. Mark commands as inspected or executed; mark checks passed, failed or not run.
- Re-run affected checks after code changes. Distinguish implementation present, validated and ready for review.
- Finish with a brief per-file change summary, verification results and remaining blockers.

## Working documents
Use suitable existing equivalents first. Otherwise use this default structure, relative to the workspace root:
- `documents/project-map.md`
- `documents/plan.md`
- `documents/issues.md`
- `documents/decisions.md`

Creating and maintaining these local working documents is permitted as part of the task. Create them progressively when useful, not as empty paperwork. Preserve existing contents and conventions. Record actual locations in the project map.

Keep AGENTS.md stable: do not put task progress here or change these rules without an explicit instruction. Do not create dated copies or parallel summaries when an existing document can be updated.

### Project map
Keep concise navigation and verified operating context:
- Purpose, workspace/repository structure and component responsibilities.
- Authoritative documentation and contracts, with exact paths and applicability.
- Designated environment and entry points for setup, build, tests and diagnostics.
- Command prerequisites, execution location and validation status; no credentials.
- Approved code-style guidance, or clearly labelled observations pending confirmation.
- Locations of plans, issues and decisions.

A document is authoritative because of explicit designation or verified project policy, not merely its folder, filename or date. Link to sources rather than duplicating architecture. Identify historical and superseded materials.

### Plan and session state
For the active task, record:
- Stable task ID, goal, approved scope and non-goals.
- Acceptance criteria and relevant source/decision links.
- Steps with status: pending, in_progress, blocked or done.
- Current progress, changed files and historical Git snapshot.
- Verification evidence and unresolved questions.
- Next concrete action, its authorization state and any prerequisite.

Update after meaningful milestones, changed scope, new evidence and before a handoff. Retain brief dated history for important changes, not a transcript of every action. Mark a step done with evidence; untested code is not validated.

Keep a completed task summary with outcome and verification. For multiple substantial tasks, use linked task files instead of making one plan unmanageable.

### Issues
Use stable IDs such as ISSUE-001. Each issue includes:
- Title, related task and status: opened, suspended or closed.
- Priority: low, medium, high or extreme, with a brief reason.
- Evidence/source, impact and next action.
- For suspended: reason for deferral and a condition or date for reconsideration.
- For closed: resolution and supporting verification, or the explicit decision to decline/accept the limitation.

Use opened for actionable or unresolved work; suspended for explicitly deferred work; closed for resolved or explicitly declined work. State transitions and reasons. Reopen the same issue when new evidence invalidates its resolution.

Priority expresses urgency/impact, not confidence: low = can wait; medium = relevant upcoming work; high = blocks the active task or threatens correctness; extreme = immediate serious impact. Propose consequential priority changes when uncertain.

### Decisions
Use stable IDs such as DEC-001. Record:
- Question, chosen/proposed approach, rationale and relevant alternatives.
- Status: proposed, accepted or superseded.
- Source and date of acceptance, affected components, related tasks/issues.
- For superseded decisions: replacement link and reason.

Implementation, a design document or an agent-generated summary alone does not establish acceptance. Record an implementation detail as agent-chosen within authorized scope when applicable; reserve accepted for evidenced user/team decisions. Do not request renewed approval merely because a branch or session changed.

## Maintenance and handoff
- Use evidence from current code and commands; previous chats are historical context.
- Keep source links and useful reasons for rejected approaches so later sessions do not repeat them.
- Show material conflicts without silently resolving them. Unknowns should remain explicit and need not block unrelated work.
- Update affected working documentation alongside implementation. Changes to approved architecture or other protected documentation require task authorization.
- Delete obsolete working versions only after corresponding work is confirmed and committed where Git applies, preserving unique rationale and references.
- Never report that a file was read, a command executed, a decision accepted or a check passed without supporting evidence.

<!-- BEGIN optional:review -->
## Independent review
Use the `reviewer` subagent (`subagent` tool, `agentScope: "both"`, project reviewer in `.pi/agents/reviewer.md`) for important changes, not after every edit. Use `reviewer-deep` instead for high-stakes work as defined under "Review-relevant paths" in the project-specific section (default: changes to core logic, metrics or thresholds, datasets or labels, or results reported outside this project). Review once per finished milestone, after self-checks, not per individual edit.

Review is required when the finished work includes any of:
- Code that produces, transforms or evaluates data or results, or implements core logic (see "Review-relevant paths").
- Changes to datasets, labels, configs or result files (see "Review-relevant paths"), including overwriting or deleting them.
- Changes to an accepted decision, contract, schema, record format or AGENTS.md rule.
- Setup or environment scripts that install, download or delete things, or run on another machine.
- A multi-file code change: code (not documents) in 3 or more files, or roughly 100 or more changed lines of code.
- Completing a task or milestone whose work meets any item above and was not yet reviewed, or handing results/findings to the user for reporting outside this project. The review covers the milestone's work, not the status edit.
- The user asks for a review.

Review is not needed for:
- Answers, read-only inspection, or re-running existing commands without changing files.
- Progress notes in working documents (plan status, issue updates) that do not change decisions or contracts.
- Wording, typo or formatting fixes, and small fixes (about 20 lines in one file) that do not change results and were verified by running them.
- Throwaway exploration in a temporary location (for example `/tmp`) that is not used for results and does not touch the review-relevant paths.

If unsure whether a change is important, ask the user in one line instead of guessing.

How to run it:
- The review task must include: task ID and goal, approved plan and acceptance criteria, the list of changed files, commands executed with their outcomes, and the current session file path (`$PI_SESSION_FILE`; if unset, the newest `*.jsonl` in this project's folder under `~/.pi/agent/sessions/`).
- The reviewer only reports; it must not modify files. Summarize its findings and verdict to the user without silently dismissing any. Fix Critical findings within the approved scope and re-run the review once; anything outside scope becomes an issue or a question to the user.
- End every summary of completed work with `Review: <verdict>` or `Review: skipped (<reason>)`. Record run reviews in the plan's verification evidence.
<!-- END optional:review -->

## Project-specific information
<!-- Project-specific section. Replace every "Not specified" that you know; leave the rest as "Not specified" (the agent asks or fills them in once verified). General rules above are unchanged. Delete these HTML comments when done. -->
- Project name and purpose: Not specified
  <!-- One or two sentences: what the project is and what "done" looks like. -->
- Working documents: [project map](documents/project-map.md), [plan](documents/plan.md), [issues](documents/issues.md), [decisions](documents/decisions.md)
- Project owner / people who approve decisions: Not specified
- Designated execution environment: Not specified
  <!-- e.g. "WSL Ubuntu on the laptop", "remote Linux VM <host>", "Docker dev container"; mention GPU if relevant. -->
- Version control for this folder: Not specified
  <!-- e.g. "Git, remote <url>, main branch protected" or "Not used for now". -->
- Build / test entry points: Not specified
  <!-- Exact commands and where to run them, or "see project map". -->
- Authoritative documentation and contracts: Not specified
  <!-- Paths or URLs of specs, API schemas, style guides that the agent must follow. -->
- Data handling policy: Not specified
  <!-- e.g. "no real customer data in this folder", "PII must not leave the VM". -->
- External services / LLM access (provider/model; no credentials here): Not specified
<!-- BEGIN optional:review -->
- Review-relevant paths: Not specified
  <!-- Code paths that trigger review (e.g. `src/`, `scripts/`), data/config/result paths (e.g. `data/`, `configs/`, `results/`), and what counts as high-stakes for `reviewer-deep`. -->
<!-- END optional:review -->
