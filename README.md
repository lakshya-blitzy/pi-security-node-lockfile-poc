# PI Security Node.js Lockfile POC

QA-only experiment for npm dependency and transitive-dependency vulnerability detection.

## Important
- Package versions are deliberately old candidate pins for scanner calibration, not a verified CVE inventory.
- Do not run application code or install dependencies.
- `package-lock.json` is not fabricated. Generate it with the command below in a controlled environment with registry access. `--package-lock-only` writes the lockfile without installing package contents; `--ignore-scripts` disables lifecycle scripts.
- No finding count is guaranteed.

## Test
1. Run `sh generate-lockfile.sh`.
2. Commit the generated `package-lock.json`.
3. Scan the repository in Blitzy.
4. Record advisory records, unique CVE IDs, remediation groups, duration, and analyzer errors.

Do not run `npm install` without `--package-lock-only`; do not run `npm start`, tests, or package scripts.
