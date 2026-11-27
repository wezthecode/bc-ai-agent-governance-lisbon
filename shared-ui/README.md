# shared-ui/ (planned)

**One UI, written once, in TypeScript.** The logic for a small "equipment service status" visual: given an equipment record and its visits, show the last visit, the next visit due and an overdue flag.

| | |
|---|---|
| Owner | The UI team |
| Agents may | **Read and reference only**, like `base-app/`. The hook already blocks edits here |
| Used by | [`bc-control-addin/`](../bc-control-addin/) and [`pcf-component/`](../pcf-component/) |

```
shared-ui/
  src/
    serviceStatus.ts     pure logic: inputs in, view model out (no host APIs)
    render.tsx           React view of the view model
  package.json
```

Nothing here knows which host it runs in. That's the contract for this folder.
