# Project 02 — Automated Repository Inspection

A standalone GitHub Actions learning project that inspects an Ubuntu runner, checks out an exact event revision, validates repository metadata and generates a temporary inspection report using a reusable Bash script.

## Architecture

`push / workflow_dispatch → runner inspection → metadata → secure checkout → revision validation → temporary report → Bash inspection → report verification`

## Repository layout

- `.github/workflows/repository-inspection.yml` — cumulative workflow, the only automatically discovered workflow.
- `scripts/inspect-repository.sh` — reusable Bash inspection implementation.
- `src/app.py` — sample tracked Python application; inspected, not deployed.
- `.gitattributes` — LF line-ending policy for Bash and YAML.
- `labs/milestones/` — reconstructed milestone templates, manual execution only when activated.
- `labs/troubleshooting/` — 14 paired failure/correction workflows.
- `labs/shell-pipeline.yml` — shell pipeline demonstration.
- `docs/LEARNING-GUIDE.md` — milestone map, lab instructions, diagnostics and engineering decisions.

## Run locally

Prerequisites: Git and Bash. Run from inside the repository:

```bash
bash -n scripts/inspect-repository.sh
bash scripts/inspect-repository.sh
```

The example Python application can optionally run with `python3 src/app.py`; the workflow does not require Python execution.

## Run in GitHub Actions

Push the repository to GitHub, or choose **Actions → Automated Repository Inspection → Run workflow** on the default branch. Expand the `inspect-runner` job. The successful run checks the event commit, creates a report in `RUNNER_TEMP`, and confirms it can be read by a subsequent step. The report appears in logs; the file itself is not uploaded and does not survive the hosted job.

## Security and design

The job uses `contents: read`, an official checkout action pinned to v7.0.1's full commit, and `persist-credentials: false`. Bash uses explicit shell selection and `set -euo pipefail`. Event context values are passed through `env` and quoted. No repository secrets, cloud credentials or paid infrastructure are required; normal GitHub Actions usage limits and billing still apply.

The main workflow checks out once with shallow history. Full history, sparse checkout, process isolation, direct execution and intentional failures are kept in separate opt-in lab templates. No lab is automatically active from the `labs/` directory.

## Troubleshooting

- Missing checkout or bad directory: inspect `pwd`, `ls -la`, and checkout logs.
- Missing parent commit: inspect shallow status and fetch sufficient history.
- Permission denied: inspect `ls -l`; use Bash or set an executable mode as appropriate.
- Bad interpreter or CRLF: check `head -n 1`, `file`, and `git ls-files --eol`.
- Checkout authorization: inspect effective token permissions; do not grant unnecessary write access.
- Commit mismatch: inspect the triggering event and checkout `ref`.
- Missing report: verify `GITHUB_ENV` writing and the report-generation step.

See `docs/LEARNING-GUIDE.md` for complete lab instructions and the milestone map.

## Verification

Local checks: Bash syntax and local execution, report assertions, YAML parsing (not full GitHub Actions schema validation). Hosted execution must be verified in the user's own GitHub Actions run. No deployment is performed.

## References

- https://github.com/actions/checkout/releases/tag/v7.0.1
- https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax
- https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-commands
- https://docs.github.com/en/actions/reference/security/secure-use
