# Example: Release Readiness Packet

## Release

`v0.2.0` adds a maintainer triage workflow and a validation script.

## Checks

- `bash scripts/validate.sh`
- README quick start still matches the file layout
- changelog includes the user-facing changes
- no private paths, tokens, or hostnames appear in docs or examples

## Release Note

```text
Adds a copyable maintainer triage workflow, milestone review skill, and validation script for checking required files and application answer lengths.
```

## Residual Risk

The examples are intentionally generic. Maintainers should adapt labels, release commands, and security reporting routes to their own project.
