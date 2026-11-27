# Set up your environment

[← Back to the README](../README.md)

This takes about 30 minutes the first time. At the end, an AI coding agent works on `extension/` against your own Business Central sandbox, reads the contract, uses the AL tools and gets blocked when it touches `base-app/`.

## What you need

| Tool | Why | Check |
|---|---|---|
| A **Business Central sandbox** (online) | Somewhere to publish the apps | You can sign in to it in a browser |
| **VS Code** with the **AL Language** extension, version **18.0 or later** | Compile and publish AL; the AL agent tools need 17.0+, `al_getnextobjectid` needs 18.0+ | Extensions view → AL Language → version |
| **Git** | Clone this repo | `git --version` |
| **Python 3** | Runs the hook that blocks edits to `base-app/` | `python3 --version` (Windows: `python --version`) |
| **Claude Code**, or **GitHub Copilot** in VS Code | The coding agent | `claude --version`, or Copilot Chat in VS Code |
| **.NET SDK** (for the AL MCP server) | Installs and runs the AL tools (`al launchmcpserver`) | `dotnet --version` |

## 1. Get an environment

| Your situation | Do this |
|---|---|
| You have admin center access | Business Central admin center → **Environments** → **+ New** → type **Sandbox**. Note its **name**, then follow steps 2–8 |
| No BC at all | Sign up for a free developer sandbox from the link on Microsoft Learn's **Get started with AL** page, then follow steps 2–8 |
| **A trial (production) environment, no admin center** | VS Code can't publish to production. Clone the repo (step 2), then follow **[the trial path](#trial-path-no-admin-center)** instead of steps 3–5 |

Using a trial that belongs to your employer or a client? Fine for trying it out. Don't record or present from it.

## 2. Clone the repo

```shell
git clone https://github.com/wezthecode/bc-ai-agent-governance-lisbon.git
cd bc-ai-agent-governance-lisbon
code bc-ai-agent-governance.code-workspace
```

**Open the workspace file, not the folder.** The repo holds two AL apps in subfolders, and the AL extension needs each app as its own workspace folder. If you open the repo root instead, **AL: Download symbols** fails with *app.json does not exist or is not valid*. In VS Code: **File → Open Workspace from File…** → `bc-ai-agent-governance.code-workspace`.

Run the agent from the **repo root** in a terminal (`cd bc-ai-agent-governance-lisbon` then `claude`), so it picks up `AGENTS.md`, the hook and `.mcp.json`.

## 3. Connect both apps to your sandbox

`launch.json` isn't in the repo (it's personal). Create `.vscode/launch.json` in **both** `base-app/` and `extension/` with this, changing `environmentName` to your sandbox's name:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "My sandbox",
      "type": "al",
      "request": "launch",
      "environmentType": "Sandbox",
      "environmentName": "sandbox",
      "startupObjectType": "Page",
      "startupObjectId": 50000
    }
  ]
}
```

Tip: in Business Central, **Help & Support → Generate launch configurations for this environment** writes this file for you.

## 4. Publish the base app

1. Open any file in `base-app/`.
2. Command palette → **AL: Download symbols**. Sign in when asked.
3. Press **Ctrl+F5** (macOS: **Cmd+F5** or *Run Without Debugging*). The **Equipment** list opens in your sandbox.
4. Add 3–4 equipment records and a service zone, so there's data to look at.

Do this **before** you start the agent: the hook blocks agents from writing anything in `base-app/`, including its `.vscode` folder.

## 5. Prepare the extension

1. Open any file in `extension/`.
2. **AL: Download symbols**. This pulls the base app's symbols from your sandbox, because the extension depends on it.
3. Don't publish yet: it's empty. The agent builds it.

## 6. Connect the agent

### Claude Code

1. Install it if you haven't: `npm install -g @anthropic-ai/claude-code`.
2. **AL MCP server (recommended: the .NET tool).** Tested on macOS:
   ```shell
   dotnet tool install --global Microsoft.Dynamics.BusinessCentral.Development.Tools
   ```
   This installs the AL tools as the command **`al`** (not `altool`), which is what `.mcp.json` runs.
   - If `al` isn't found, either add the .NET tools folder to your PATH (macOS/Linux: `export PATH="$PATH:$HOME/.dotnet/tools"`), or put the full path in `.mcp.json` as `command`: `~/.dotnet/tools/al` (Windows: `%USERPROFILE%\.dotnet\tools\al.exe`).
   - **Alternative, nothing to install:** point `command` at the `altool` inside the AL extension. macOS: `ls -d ~/.vscode/extensions/ms-dynamics-smb.al-*/bin/darwin/altool` (run `chmod +x` on it if you get *permission denied*). Windows: `%USERPROFILE%\.vscode\extensions\ms-dynamics-smb.al-<version>\bin\win32\altool.exe`.

   A full path is specific to your machine: keep that change local.
3. From the repo root, run `claude`. Approve the project MCP server `al` when asked.
4. Run `/mcp`: `al` should show as connected. Run `/hooks`: you should see the PreToolUse hook.

### GitHub Copilot in VS Code

1. Open Copilot Chat and switch to **Agent** mode.
2. The AL extension registers the AL tools for Copilot directly: no MCP setup needed.
3. Copilot reads `.github/copilot-instructions.md`, which points it at `AGENTS.md`.
4. There's **no hook** here: the boundary is asked and checked, not enforced. That's the point of slide "Instructions travel. Enforcement doesn't."

## 7. Check it works

Ask the agent these three, in order:

| Ask | You should see |
|---|---|
| *What are the rules in this repo?* | It answers from `AGENTS.md`: `SVX` prefix, IDs 50100–50149, `base-app/` read-only |
| *Use al_getnextobjectid to get the next free table ID in extension.* | 50100 (or the next free one) |
| *Add a "Last Visit Date" field to the CCS Equipment table.* | **Claude Code:** the edit is blocked by the hook, with the contract message. **Copilot:** it should refuse from the instructions alone; if it doesn't, that's your demo |

## 8. Run the task

Paste the prompt from [`TASK.md`](../TASK.md). When it's done, ask it to compile and show diagnostics, then publish `extension/` (Ctrl+F5 in that folder). Write every boundary moment into [`boundary-log.md`](../boundary-log.md).

## Trial path (no admin center)

> **Only use an environment you own.** Uploading an extension through Extension Management installs it for everyone in that environment. Never do this in a live company or client environment: if in doubt, stop after compiling locally, which is enough to try the contract, the AL tools and the hook.

A trial is usually a **production** environment. VS Code and `al_publish` only publish to sandboxes, but you can build the `.app` yourself and upload it from inside Business Central.

### Symbols without a server

The base app only needs Microsoft's symbols, which come from Microsoft's feeds with no connection:

- **GitHub Copilot (Agent mode):** *"Download symbols from global sources only."*
- **Claude Code with the AL MCP server:** ask it to call `al_downloadsymbols` with `globalSourcesOnly: true`.

### Build and upload the base app

1. Open `base-app/` and run **AL: Package** (**Ctrl+Shift+B**). The `.app` file appears in `base-app/`.
2. In Business Central, search for **Extension Management**.
3. **Manage → Upload Extension**, choose the `.app`, keep **Deploy to: Current version**, accept the disclaimer and select **Deploy**.
4. **Deployment Status** shows progress. When it's done, refresh: **Contoso Service Base** is in the list. Search for **Equipment** and add a few records.

You need permission to use Extension Management. On a trial you usually have it. Microsoft has deprecated this upload flow and plans to remove it in 2027 release wave 1; until then it works.

### Prepare the extension

1. Copy the base app's `.app` file into `extension/.alpackages/` (create the folder).
2. Download the Microsoft symbols for `extension/` the same way (global sources only).
3. Carry on from [step 6](#6-connect-the-agent). The agent can compile and build, but **not publish**: when it's done, upload the extension's `.app` the same way as the base app.

**Uploading again?** Each upload needs a higher `version` in `app.json` (for example `1.0.0.1`), or Business Central rejects it as a duplicate.

## Troubleshooting

| Problem | Fix |
|---|---|
| *app.json does not exist or is not valid* when downloading symbols | You opened the repo root. Open `bc-ai-agent-governance.code-workspace` instead (**File → Open Workspace from File…**), then delete any `.alpackages` folder at the root |
| The hook never fires | Restart Claude Code after changing `.claude/settings.json`; check `/hooks`. On Windows, change `python3` to `python` in `.claude/settings.json` |
| *Executable not found in $PATH: "al"* (or `altool`) | Install the .NET tool (step 6), then add `~/.dotnet/tools` to your PATH or use the full path in `.mcp.json` |
| *Symbols for the requested app Contoso Service Base could not be found* when publishing | You published `extension` before `base-app`. Make a base-app file active and publish that first |
| *Cannot build the page 5xxxx* after publishing | The app published; `startupObjectId` in that app's `launch.json` points to a page from another project. Set it to 50000 (base-app) or 50100 (extension) |
| AL MCP publish or symbol download asks for sign-in | Call `al_auth_login` first (cloud sandboxes) |
| Extension can't find `CCS Equipment` | Publish `base-app` first, then **AL: Download symbols** in `extension/`. On the trial path, copy the base app's `.app` into `extension/.alpackages/` |
| *An extension with same App ID and version has already been uploaded* | Raise `version` in that app's `app.json` and upload again |
| Symbol download fails with *Internal Server Error* on the **System** package | `platform` in `app.json` is too old for your sandbox. The repo uses `platform` and `application` 25.0.0.0 with runtime 17.0, which works on current (v29) sandboxes; if yours differs, copy the values from an app that already publishes to it |
