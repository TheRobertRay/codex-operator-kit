# Example: Live Surface Verification

## Failure

After a deployment, the application shell loads but its main screen stays blank.

## Evidence Ladder

- Configuration: deployment points at the intended commit.
- Process: web service is running.
- Route: HTML returns `200`.
- Product behavior: HTML references a JavaScript bundle that returns `404`.
- User acceptance: the screen cannot render.

## Repair

Update the deployment artifact path so the HTML and generated bundle names come from the same build output. Do not restart unrelated services.

## Verification

Primary verifier:

```text
Load the public route and confirm every referenced script and stylesheet returns 200.
```

Near-miss check:

```text
Open the main interaction and confirm the current release identifier appears in the visible screen.
```

## Receipt

```text
Root cause: the HTML and asset directory came from different builds.
Changed: deployment artifact selection only.
Verified: public route, referenced assets, and the main visible interaction.
Residual risk: old cached HTML may persist until its normal cache window expires.
```
