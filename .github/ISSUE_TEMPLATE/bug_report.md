---
name: Bug report
about: Create a report to help us improve
title: "Bug: "
labels: bug

---

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `.\FullUpdate.ps1` (or with `-Force` flag)
2. See error or unexpected behavior
3. Check logs in `C:\Scripts\Logs\UpdateLog-*.txt`

**Expected behavior**
A clear and concise description of what you expected to happen.

**Logs/Output**
Please attach relevant log excerpts from `C:\Scripts\Logs\UpdateLog-[DATE].txt` or paste error messages here.

**Environment (please complete the following information):**
 - OS: Windows 10 / Windows 11 / Windows Server
 - PowerShell version: [e.g. 5.1, 7.2, 7.4]
 - Script version: FullUpdate.ps1 v1.1 (check script header)
 - Admin privileges: Yes / No

**Additional context**
- Did the script run previously without errors?
- Are required modules installed? (PSWindowsUpdate, BurntToast)
- Any custom path configurations?
- Relevant Event Viewer errors?
