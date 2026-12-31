# Contributing

Bug reports and ideas are welcome in the [issues](https://github.com/CodyRWhite/IntuneWin32AppPackage/issues). Please report security
problems [in private](SECURITY.md) instead.

## Changes

1. Make a branch for one topic, such as `feature/short-name`.
2. Try the module in Windows PowerShell 5.1, with a test folder and test files.
3. Run the check: `python3 tools/check_repository.py`.
4. Open a pull request into `main`. Say what changes and how you tried it.

It can be merged when the checks pass and all comments are settled.

**The templates are checked.** Issues and pull requests need text under each heading. Tick each line of the checklist, or write
`(n/a: reason)` after it. A comment says what is still missing, and an edit runs the check again. An incomplete issue
closes after 14 days without an answer.

## What Never Gets Committed

Never commit installers, `.intunewin` packages, keys or other secrets.
