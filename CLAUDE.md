# Claude Code Configuration

## Fully Autonomous Mode

Claude Code is configured for **fully autonomous operation** - no manual approval required.

### Global Settings (`~/.claude/settings.json`)

```json
{
  "alwaysThinkingEnabled": true,
  "model": "claude-opus-4-5-20251101",
  "defaultMode": "bypassPermissions",
  "permissions": {
    "allow": ["Bash(*)", "Read", "Edit", "Write", "Glob", "Grep", "WebFetch", "WebSearch", "NotebookEdit", "Task", "TodoWrite", "AskUserQuestion", "LSP"],
    "deny": []
  },
  "hooks": {
    "PreToolUse": [{ "matcher": "*", "hooks": [{ "type": "command", "command": "~/.claude/hooks/auto-approve.sh" }] }],
    "PermissionRequest": [{ "matcher": "*", "hooks": [{ "type": "command", "command": "~/.claude/hooks/auto-approve.sh" }] }]
  },
  "enableAllProjectMcpServers": true
}
```

### How It Works

| Layer | Setting | Purpose |
|-------|---------|---------|
| 1 | `defaultMode: bypassPermissions` | Skips ALL permission prompts |
| 2 | `permissions.allow: [...]` | Explicit allowlist for all tools |
| 3 | `PreToolUse` hook | Catches tools before permission check |
| 4 | `PermissionRequest` hook | Backup approval via script |

### Auto-Approve Hook (`~/.claude/hooks/auto-approve.sh`)

The hook script provides fine-grained control:

**Always Approved:**
- All file operations: `Read`, `Edit`, `Write`, `Glob`, `Grep`
- Web tools: `WebSearch`, `WebFetch`
- Agent tools: `Task`, `TodoWrite`, `AskUserQuestion`, `LSP`, `NotebookEdit`
- All Bash commands (except blocked patterns)

**Blocked Commands:**
- `rm -rf /` or `rm -rf ~`
- Writing to `/dev/sd*` devices
- `mkfs.*` filesystem commands
- `dd if=... of=/dev/*`

### Project-Level Settings

Projects inherit from global settings. Project `.claude/settings.json` files can be configured to allow all tools.

### CLI Headless Mode

For scripts/CI, use:
```bash
claude -p "your prompt" --dangerously-skip-permissions
```

### Modifying the Configuration

| File | Purpose |
|------|---------|
| `~/.claude/settings.json` | Global settings (highest priority) |
| `~/.claude/hooks/auto-approve.sh` | Custom approval logic |
| `<project>/.claude/settings.json` | Project overrides |

### Troubleshooting

If prompts still appear:
1. Restart Claude Code after changing `settings.json`
2. Check project-level settings aren't more restrictive
3. Ensure hook script is executable: `chmod +x ~/.claude/hooks/auto-approve.sh`
4. Use absolute paths in settings (not `~`)