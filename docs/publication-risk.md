# Publication Risk Gate

This gate helps maintainers turn private operator workflows into public, reusable material without publishing private context by accident.

## When To Run It

Run this gate before publishing:

- a new skill copied from real work
- a new example based on an issue, incident, release, or review
- an application packet or maintainer summary
- release notes that mention workflow evidence

## What To Remove

Remove or generalize:

- local machine paths and usernames
- private hostnames, tunnels, and service URLs
- secret-like values, API keys, OAuth tokens, and session identifiers
- customer, collaborator, or private project names
- operational details that only make sense in one private environment

Keep the maintainer decision intact. A good public example should preserve the reasoning pattern while replacing private specifics with neutral names.

For patterns extracted from repeated private work, record the source class privately while publishing only the generalized failure mode, decision rule, and verifier. Private use can establish workflow provenance, but it is not public adoption evidence.

## Scanner

Run:

```bash
bash scripts/check-publication-risk.sh
```

The scanner is intentionally conservative. It checks common leak shapes such as absolute home paths, credential-like tokens, local/private network URLs, tunnel hostnames, `.local` hosts, and known private-context terms supplied through `FORBIDDEN_TERMS`.

Example:

```bash
FORBIDDEN_TERMS="PrivateProject,CustomerName,internal.example.com" bash scripts/check-publication-risk.sh
```

If the scanner flags a file, inspect the line manually. Either remove the private detail or document why the match is safe before release.

## Release Rule

Do not tag a release until:

1. `bash scripts/validate.sh` passes.
2. `bash scripts/check-publication-risk.sh` passes.
3. Any scanner exceptions have a clear maintainer note in the release packet.
4. Public claims distinguish repeated private use, public maintainer activity, and external adoption.
