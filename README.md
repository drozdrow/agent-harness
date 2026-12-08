# agent-harness

Reusable working-document harness for coding agents (built for [pi](https://github.com/earendil-works/pi), works with any agent that reads `AGENTS.md`).
It gives a new project a set of general agent rules (planning, authorization, Git safety, verification, evidence-based reporting) and a ready structure for the agent's working documents: project map, task plan, issues and decisions. Optional reviewer subagents are included.

## Contents
```
install.sh                         copies template/ into a project, never overwrites
template/
  AGENTS.md                        general rules + "Project-specific information" section to fill in
  documents/project-map.md         navigation and verified operating context (skeleton)
  documents/plan.md                task index, current state, conventions
  documents/tasks/TASK-template.md template for one task file
  documents/issues.md              issue log format (ISSUE-001, ...)
  documents/decisions.md           decision log format (DEC-001, ...)
  .pi/agents/reviewer.md           optional independent reviewer subagent
  .pi/agents/reviewer-deep.md      optional deep reviewer for high-stakes work
```

## Use in a new project
```bash
git clone https://github.com/drozdrow/agent-harness.git /tmp/agent-harness
/tmp/agent-harness/install.sh /path/to/project              # with reviewers
/tmp/agent-harness/install.sh --no-review /path/to/project  # without reviewers
rm -rf /tmp/agent-harness
```
`install.sh` copies files into the project root (pi only reads `AGENTS.md` from the working directory or its parents and project subagents from `<root>/.pi/agents/`). Existing files are skipped, so it is safe to run in a project that already has some of them. `--dry-run` shows what would happen. No `.git` from this repo ends up in your project.

## Fill it in
1. `AGENTS.md`, section **Project-specific information**: replace every `Not specified` you already know (purpose, owner, execution environment, version control, build/test commands, authoritative docs, data policy, LLM access, and review-relevant paths if you use reviewers). Leave unknown fields as `Not specified`; the agent asks or fills them in once verified. Delete the HTML guidance comments when done.
2. Leave the rules above that section unchanged unless you deliberately want different rules for this project.
3. `documents/*`: you don't need to fill these in by hand. On the first session, ask the agent to "initialize the working documents": it inspects the project and fills `project-map.md`, creates `TASK-001` from `tasks/TASK-template.md`, and adds the first issues/decisions. The HTML comments in each file describe the expected content.
4. If the project already has equivalent documents (e.g. `docs/architecture.md`, an issue tracker), point to them in `project-map.md` instead of duplicating; AGENTS.md tells the agent to prefer existing equivalents.

## Optional: reviewer subagents
The `Independent review` section in `AGENTS.md` and `.pi/agents/reviewer*.md` are optional (`install.sh --no-review` leaves them out of newly copied files; it never removes reviewer files or review sections that already exist in the project). To use them:
- Install the pi subagent extension once per machine: copy `examples/extensions/subagent/` from the installed pi package to `~/.pi/agent/extensions/subagent/` (re-copy after pi updates if the example changes).
- Make sure the reviewer models are available (`/login` for the provider). Defaults: `reviewer` = `openai/gpt-6-luna`, `reviewer-deep` = `openai/gpt-6.2-sol:high`; change the `model:` line in each file for another provider. Both files share the same prompt, so edit both when changing it.
- Fill **Review-relevant paths** in the project-specific section of `AGENTS.md`.
- Smoke test: ask the agent to call the `reviewer` subagent with `agentScope: "both"` and reply `OK`.

To remove the reviewers later: delete `.pi/agents/reviewer*.md` and the text between `<!-- BEGIN optional:review -->` and `<!-- END optional:review -->` in `AGENTS.md` (two blocks).

## Updating the template
Edit files under `template/` and commit. Projects that already installed it are not updated automatically; compare with `diff -r template/ /path/to/project` and copy changes by hand.
