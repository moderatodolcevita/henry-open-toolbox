# Henry's Open Toolbox

Open source skills and tools shared by Codex, Claude Code, and Antigravity.

## Skills

Skills are stored under `skills/<name>/SKILL.md`. On this PC, the three agents read the shared installation at `C:\Users\Henry\.agents\skills`.

### Update the shared installation

Run this from the repository folder in PowerShell:

```powershell
git pull
.\sync-skills.ps1
```

To add or edit a skill, change its folder under `skills/`, commit and push it, then run the update commands above on this PC.
