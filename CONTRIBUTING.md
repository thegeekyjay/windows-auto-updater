# Contributing to Windows Auto Updater

Thanks for your interest in contributing! This document outlines the recommended workflow and guidelines to make contributions smooth and consistent.

## Getting started
1. Fork the repository and create a feature branch from `main`.
2. Make changes in a topic branch (feature/bugfix). Keep commits small and focused.
3. Run the test suite locally (see below) and ensure linting passes.
4. Open a Pull Request against `main` and fill the PR template.

## Development environment
- PowerShell 5.1 or PowerShell 7+
- Administrative privileges required for testing (script validates admin rights)
- Install required modules locally:

```powershell
Install-Module -Name Pester -Scope CurrentUser -Force
Install-Module -Name PSScriptAnalyzer -Scope CurrentUser -Force
Install-Module -Name PSWindowsUpdate -Scope CurrentUser -Force
Install-Module -Name BurntToast -Scope CurrentUser -Force
```

## Tests
We use Pester for unit/integration tests. Run the test suite from the repo root:

```powershell
Invoke-Pester -Script .\tests -EnableExit
```

Note: Tests validate script structure and documentation, not actual update execution.

## Linting
We use PSScriptAnalyzer with the provided `PSScriptAnalyzerSettings.psd1`. Run:

```powershell
Invoke-ScriptAnalyzer -Path . -Settings PSScriptAnalyzerSettings.psd1 -Recurse
```

## Script Testing
Before submitting a PR, test the script manually:

```powershell
# Test without Force (respects daily skip)
.\FullUpdate.ps1

# Test with Force flag (bypasses daily check)
.\FullUpdate.ps1 -Force

# Check help documentation
Get-Help .\FullUpdate.ps1 -Full
```

## Commit messages
Use clear, imperative commits. Example:

```
Add: new feature X
Fix: adjust behavior for Y
Docs: update README
Test: improve test coverage
```

## Pull request process
- Ensure tests and linting pass locally
- Script must validate admin privileges and handle missing modules gracefully
- Link any related issues
- Provide steps to reproduce for bug fixes
- Update README.md if behavior changes

## Reporting a bug
Use the bug report issue template and include:
- PowerShell version (`$PSVersionTable`)
- Script version (from FullUpdate.ps1)
- Relevant log excerpt from `C:\Scripts\Logs\`
- Steps to reproduce
- Admin privilege status
