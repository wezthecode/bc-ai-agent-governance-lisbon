# Extending Business Central with an AI coding agent: governance first

The companion repo for the session *Extending Business Central with an AI Coding Agent: A Governance-First Approach* at **AIERP Summit Lisbon, 27 November 2026**. Clone it, follow [docs/setup.md](docs/setup.md), and try it on your own sandbox.

**The point:** "AI can write AL" is a thin claim. The real test is an agent extending a system it didn't design, without rebuilding or editing what isn't its to change. The thing that makes that work is a written contract, plus something that enforces the parts you can't afford to leave to good behaviour.

## What's here

| Path | What it is |
|---|---|
| [`AGENTS.md`](AGENTS.md) | **The contract.** Prefix, ID range, naming, and the boundary: what the agent owns and what it must only reference. Take this home and edit it |
| [`CLAUDE.md`](CLAUDE.md) | One line, `@AGENTS.md`. Claude Code reads `AGENTS.md` on its own only when there's no `CLAUDE.md`, so this imports it explicitly |
| [`.github/copilot-instructions.md`](.github/copilot-instructions.md) | Points GitHub Copilot at the same contract |
| [`.claude/settings.json`](.claude/settings.json) + [`.claude/hooks/protect_base_app.py`](.claude/hooks/protect_base_app.py) | A Claude Code **PreToolUse hook** that blocks edits to `base-app/` and to the contract itself, whatever the agent decides |
| [`.mcp.json`](.mcp.json) | Registers Microsoft's **AL MCP server** for Claude Code (runs `al`, from the AL Development Tools .NET tool), so it can compile, read diagnostics and get the next free object ID |
| [`base-app/`](base-app/) | A small clean-room app that "already exists": equipment and service zones. The agent may reference it, never change it |
| [`extension/`](extension/) | An empty app that depends on the base app. This is where the agent works |
| [`shared-ui/`](shared-ui/), [`bc-control-addin/`](bc-control-addin/), [`pcf-component/`](pcf-component/) | **Planned:** one UI in shared TypeScript, wrapped for BC and for Power Apps |
| [`docs/setup.md`](docs/setup.md) | **Start here:** environment setup, step by step |
| [`TASK.md`](TASK.md) | The task to give your agent, and what to look for |
| [`boundary-log.md`](boundary-log.md) | The session's run, and a table for yours |

## Governance, before and after agents

Governance in BC development isn't new: standards, ownership, review gates, a pipeline and environments, usually run through PR review, code analyzers and AL-Go for GitHub. All of it assumes the contributor is a person who read the wiki and waits for review. An agent is a different contributor: fast, literal, takes the shortest path and doesn't remember last week's review. So governance moves left, from catching problems after the fact to rules before and enforcement during. Nothing you already have goes away.

| ALM control today | With an AI coding agent |
|---|---|
| Standards in a wiki | `AGENTS.md` in the repo, read on every task |
| ID and prefix allocation | `idRanges` plus `al_getnextobjectid`: no guessing |
| Analyzers in the pipeline | `al_compile` and `al_getdiagnostics` inside the agent's loop |
| CODEOWNERS and branch protection | Still there, plus a hook that blocks the edit before it's made |
| PR review | Still there. Review the boundary log as well as the diff |
| Audit trail in git | Git history, plus the boundary log of what the agent tried |

## Three layers of guard rails

| Layer | How | Travels between tools? |
|---|---|---|
| **Asked** | `AGENTS.md`: rules the agent reads and should follow | Yes: Claude Code, GitHub Copilot and other agents read instruction files |
| **Checked** | Microsoft's AL agent tools (`al_getnextobjectid`, `al_compile`, `al_getdiagnostics`) via the AL MCP server or VS Code | Yes: same tool names in VS Code and MCP |
| **Enforced** | The PreToolUse hook: the edit never happens | **No:** hooks are tool-specific. Check what your agent offers |

Behind all three, your normal ALM still runs: PR review, CODEOWNERS and the pipeline are the last line, not the first.

## Try it

**Full walkthrough: [docs/setup.md](docs/setup.md)** (about 30 minutes): sandbox, publish the base app, connect Claude Code or GitHub Copilot, check the hook, run the task.

## What the contract can't prevent

- **Wrong business logic that compiles.** The contract keeps the agent in its lane; it doesn't make it right.
- **A plausible but wrong relation.** `TableRelation` to the right table, the wrong field.
- **Tests it wrote to pass.** Review the tests as hard as the code.
- **Scope creep inside the lane.** Fields and pages nobody asked for.

## Next step

The same UI logic as a BC control add-in and a Power Apps PCF component, from one shared TypeScript package. The folders are in place, code to follow:

```
shared-ui/          shared TypeScript core: read-only for agents, like base-app/
bc-control-addin/   Business Central wrapper (controladdin object): the agent's
pcf-component/      Power Apps wrapper (PCF manifest + lifecycle): the agent's
```

Same contract idea: the shared core is protected, the agent owns the thin wrappers, and each host keeps its own integration contract.

Everything here is a clean-room demo. Names are generic and there's no customer or employer code.
