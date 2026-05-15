---
name: command-display-not-execute
description: When asked for a command, just show it — don't execute it automatically
metadata:
  type: feedback
---

**Rule**: When the user asks for or mentions a command, respond by showing/telling the command, not by executing it.

**Why:** The user prefers to control when and whether commands run. Auto-executing assumes intent that isn't there and wastes permissions/interactions.

**How to apply:** If the user says "show me the command for X" or "what's the fc-list command", just respond with the command text. Only execute if explicitly asked ("run fc-list" or "execute X").
