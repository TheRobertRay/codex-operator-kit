# Example: PR Review Gate

## PR Claim

The PR says it fixes stale asset loading after deployment.

## Review Checklist

- Does the diff update the asset manifest or only restart the service?
- Is there a browser-visible verification path?
- Are old assets redirected, removed, or left as stale compatibility files?
- Does the change affect cache headers or only local build output?

## Review Comment

```text
The code change looks directionally right, but I do not see proof that the browser-visible asset chain now points at the new bundle. Please add the exact route check or screenshot evidence showing the HTML references the current asset name after deploy.
```

## Merge Standard

Merge only after validation proves the real route serves the new asset reference.
