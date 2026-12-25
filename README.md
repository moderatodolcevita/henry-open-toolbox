# Henry's Open Toolbox

Open source skills and tools shared by Codex, Claude Code, and Antigravity.

## Skills

Skills are stored under `skills/<name>/SKILL.md`. On this PC, the three agents read the shared installation at `C:\Users\Henry\.agents\skills`.

### Check for updates

From the repository folder in PowerShell, fetch the latest GitHub version and compare it with the installed skills:

```powershell
git pull
.\check-skills.ps1
```

If the checker lists differences or missing files, install the repository versions:

```powershell
.\sync-skills.ps1
```

To add or edit a skill, change its folder under `skills/`, commit and push it, then run the update commands above on this PC.
