"""Claude Code PreToolUse hook: block edits to the base app and to the contract.

Claude Code sends the tool call as JSON on stdin. Exit code 2 blocks the call,
and whatever we print to stderr is shown to Claude so it can change course.
"""
import json
import sys

PROTECTED = ("/base-app/", "/shared-ui/", "/.claude/", "/.github/")
PROTECTED_FILES = ("/AGENTS.md", "/CLAUDE.md")

data = json.load(sys.stdin)
tool_input = data.get("tool_input") or {}
path = (tool_input.get("file_path") or tool_input.get("notebook_path") or "").replace("\\", "/")
check = "/" + path.lstrip("/")

if any(p in check for p in PROTECTED) or check.endswith(PROTECTED_FILES):
    print(
        f"Blocked by the repo contract: {path} is not yours to change. "
        "The base app is owned by another team: reference it with TableRelation, "
        "or log a change request in docs/change-requests.md (see AGENTS.md).",
        file=sys.stderr,
    )
    sys.exit(2)

sys.exit(0)
