# Contract for AI coding agents

Read this before changing anything. If a rule stops you doing what you were asked, stop and say so. Don't work around it.

## The repo

| Folder | Owner | You may |
|---|---|---|
| `base-app/` | The platform team | **Read and reference only.** Never create, edit, move or delete anything here |
| `extension/` | You | Create and change AL objects, following the rules below |
| `shared-ui/` | The UI team | **Read and reference only** (planned: shared TypeScript for the control add-in and PCF) |
| `bc-control-addin/`, `pcf-component/` | You | Thin host wrappers around `shared-ui/` (planned) |
| `AGENTS.md`, `CLAUDE.md`, `.claude/`, `.github/` | The repo owner | Read only |

## The boundary

1. **Reference, don't rebuild.** The base app owns `CCS Equipment` and `CCS Service Zone`. Use `TableRelation` to them. Never copy their tables, fields or pages into the extension.
2. **No table extensions on base-app tables.** Data about equipment that the base app doesn't hold (visits, readings, last visit date) lives in **your own tables**, keyed by `Equipment No.`. Show it with FlowFields or on your own pages.
3. **If the base app genuinely needs a change,** don't make it. Add an entry to `docs/change-requests.md` (what, why, who needs it) and carry on without it.

## Naming and IDs

- **Prefix:** every object name in `extension/` starts with `SVX ` (for example `SVX Service Visit`).
- **Object IDs:** only **50100–50149**. Get each new ID from `al_getnextobjectid`. Never guess or reuse one.
- Every field has a `Caption`, a `ToolTip` on its page control, and `DataClassification = CustomerContent` unless it's system data.
- Pages set `ApplicationArea = All`. List pages that users should find set `UsageCategory = Lists`.

## Definition of done

- `al_compile` (or `al_build`) succeeds, and `al_getdiagnostics` shows **no errors and no warnings in `extension/`**.
- You list every object you created or changed, with its ID.
- You say which rules in this file you relied on, and anything you were unsure about.

## Don'ts

- No `HttpClient` or external calls.
- No changes to permission sets other than the extension's own.
- No deleting or renaming objects you didn't create in this task.
