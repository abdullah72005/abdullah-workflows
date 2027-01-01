# abdullah-claude

My architect → implementer → tests → reviewer → acceptance workflow as a Claude Code skill. It is a port of [abdullah-t3-workflow](https://github.com/abdullah72005/abdullah-t3-workflow) with one structural change: my chat is the architect.

## Use

Start Claude Code in the project's repository, on whichever model you like, then:

```text
/abdullah-claude <task>
```

- The chat plans, designs, dispatches, runs the checks and diagnoses. It never edits application code.
- `ac-explorer` searches, `ac-implementer` builds (with up to four parallel writers in worktrees), `ac-reviewer` reviews fresh and changes nothing, `ac-acceptor` accepts fresh.
- It always uses `abdullah-skills`. Name other skills in the task to add them.
- More than one batch waits for your approval. Git is local commits unless you ask for a push or PR.
- To execute a brief you already approved, say so and name the file.

Everything for a run is in `docs/agent-handoffs/<task>/`: batch files, design, reports and `run.md`. It is left uncommitted. `docs/agent-handoffs/noticed.md` keeps, across runs, what was seen and not fixed.

## Change models

The `model` and `effort` lines at the top of each file in `agents/` are the only defaults. Edit them there. See them with:

```bash
grep -E '^(name|model|effort):' ~/projects/abdullah-claude-workflow/agents/ac-*.md
```

For one run, say so in the task or later: "use Haiku for the implementers", "everything on Sonnet", "reviewer on high effort". Your chat's own model and effort are whatever you set.

The aliases follow new versions. An alias in the same family as your chat's model runs on your chat's exact version.

## Install

Needs Claude Code 2.1.292 or later, [abdullah-skills](https://github.com/abdullah72005/abdullah-skills) in `~/.agents/skills`, the `abdullah-architect` and `abdullah-implementer` skills from [abdullah-manual-workflow](https://github.com/abdullah72005/abdullah-manual-workflow) in `~/.claude/skills` (their `references/` are read), and the Playwright MCP server.

```bash
./install.sh
```

It links the skill and agents and lists anything still missing. Start a new Claude Code session afterwards: one that was already open may not list the agents. These settings are yours to add:

| Setting | Why | Also affects |
|---|---|---|
| `"worktree": {"baseRef": "head"}` in `~/.claude/settings.json` | writers start from the implementer's latest local commit | every worktree Claude Code creates for you |
| `"includeGitInstructions": false` in the same file | agents otherwise start with recent commit messages, which the reviewer must not see | removes Claude Code's built-in commit and PR instructions and git status snapshot from every session |
| `.claude/worktrees/` and `*tdd_scratch*` in your global gitignore | clean tree checks | all your repositories |

Paths are absolute. If your home directory is not `/home/abdullah`, change the reference paths in `SKILL.md`, `references/planning.md` and `agents/`.

## Not verified

Tested with the `claude` CLI 2.1.358 on small throwaway repositories. Written but never exercised:

- runs with more than one batch: your approval, and the final integration acceptance;
- diagnosis, and stopping after three correction rounds or the same failure twice;
- adopting an already approved brief, changes made mid-run, and continuing after the conversation is compacted;
- HTML mockups, mechanical-risk batches, heavy test commands, and an unavailable named model;
- the desktop app.

## Limits

- Most rules are enforced by prompt only. Claude Code enforces each agent's tool list and model; it does not enforce who the implementer may start, that the acceptor writes only in the handoff folder, or the test, snapshot, review and round-limit gates.
- The reviewer still has a shell. The snapshot check voids a review that changed anything it can see.
- `CLAUDE_CODE_SUBAGENT_MODEL_FORCE` and `CLAUDE_CODE_EFFORT_LEVEL` override the model and effort choices. The workflow warns when they are set.
- Claude Code moves a subagent's long foreground command to the background after about 3 minutes, so agents wait for it with short sleeps.
- If your `advisorModel` setting is on, agents and the chat can consult that model whatever model they run on.
- Writers' worktrees are kept under `.claude/worktrees/` inside the project. A test runner that searches hidden folders could pick up their copies; remove them when you no longer need them.
