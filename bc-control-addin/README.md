# bc-control-addin/ (planned)

The **Business Central** wrapper around [`shared-ui/`](../shared-ui/). The agent owns this folder.

```
bc-control-addin/
  ControlAddIn.al        controladdin object: scripts, size, events, procedures
  src/
    host.ts              BC glue: Microsoft.Dynamics.NAV.InvokeExtensibilityMethod in, SetData out
  build/                 bundled script referenced by ControlAddIn.al
```

Host contract: the AL `controladdin` object, events raised to AL, procedures called from AL. Hosted on a page in `extension/`.
