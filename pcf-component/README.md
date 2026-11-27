# pcf-component/ (planned)

The **Power Apps** wrapper around [`shared-ui/`](../shared-ui/). The agent owns this folder.

```
pcf-component/
  ControlManifest.Input.xml   properties, data set, resources
  index.ts                    init / updateView / getOutputs / destroy
  package.json                pac pcf init + build tooling
```

Host contract: the PCF manifest and lifecycle (`init`, `updateView`, `getOutputs`, `destroy`). Hosted in a model-driven app.
