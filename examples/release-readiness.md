# Example: Release Readiness Packet

## Release

`v0.1.1` adds a publication-risk scanner and expands the release-readiness workflow.

## Checks

- [ ] `bash scripts/validate.sh`
- [ ] `bash scripts/plugin-smoke.sh` when plugin packaging changed
- [ ] `bash scripts/check-publication-risk.sh`
- [ ] plugin manifest version matches the changelog and intended release tag
- [ ] README quick start still matches the file layout
- [ ] changelog includes the user-facing changes
- [ ] release notes describe user-facing changes, not internal work logs
- [ ] examples and skills avoid private paths, tokens, hostnames, project names, and account identifiers
- [ ] known residual risks are explicit

## Release Note

```text
Adds copyable maintainer workflow checks, including release-readiness and publication-risk gates for validating reusable operator material before public release.
```

## Residual Risk

The examples are intentionally generic. Maintainers should adapt labels, release commands, and security reporting routes to their own project.
