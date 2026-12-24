# abdullah-workflows

All my agent workflows in one place, with their history.

| Folder | What it is | Source repo |
|---|---|---|
| [abdullah-claude-workflow](abdullah-claude-workflow/) | Architect, implementer, reviewer and acceptor workflow as a Claude Code skill | [repo](https://github.com/abdullah72005/abdullah-claude-workflow) |
| [abdullah-t3-workflow](abdullah-t3-workflow/) | The same pipeline, run natively on T3 Code | [repo](https://github.com/abdullah72005/abdullah-t3-workflow) |
| [abdullah-orchestrator](abdullah-orchestrator/) | Durable multi-agent engineering from one Codex or Claude conversation | [repo](https://github.com/abdullah72005/abdullah-orchestrator) |
| [abdullah-manual-workflow](abdullah-manual-workflow/) | Human-led architect and implementer sessions | [repo](https://github.com/abdullah72005/abdullah-manual-workflow) |
| [abdullah-skills](abdullah-skills/) | Engineering rules and skill picks the workflows use | [repo](https://github.com/abdullah72005/abdullah-skills) |

## Updating

These folders are copies. Make changes in the source repo, push them there, then run:

```bash
./sync
```

It pulls each source repo's `main` into its folder. Push afterwards with `git push`.

To install a workflow, follow the README in its source repo.
