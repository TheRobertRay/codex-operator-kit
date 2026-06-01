# Example: Issue Triage Packet

## Input

A user reports that a CLI command exits successfully but the generated file is missing.

## Triage

- Evidence needed: exact command, working directory, expected output path, tool version, and logs.
- Duplicate search: look for existing issues mentioning missing output, dry-run mode, and path expansion.
- Risk: a successful exit code may hide a skipped write path.

## Maintainer Response

```text
Thanks for the report. I need one concrete reproduction path before marking this actionable: the exact command, the working directory, expected output path, and the version you ran. A successful exit with no file usually means either dry-run mode, path expansion, or a skipped write branch, so I want to avoid guessing at the fix.
```

## Next Action

Label as `needs-repro`. Convert to `bug` only after the missing write path is confirmed.
