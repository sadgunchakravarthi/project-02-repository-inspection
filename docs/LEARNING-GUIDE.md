# Learning guide

## How the milestones connect

| Milestone | Integrated capability | Preserved practice |
| --- | --- | --- |
| 01 | Pre-checkout runner inspection | `labs/milestones/01.yml` |
| 02 | Official action invocation | `02.yml` |
| 03 | Workspace and Git inspection | `03.yml` |
| 04 | HOME, workspace, temporary storage, paths | `04.yml` |
| 05 | Explicit Bash and working directories | `05.yml`, `labs/shell-pipeline.yml` |
| 06 | GitHub context and metadata | `06.yml` |
| 07 | Repository script, LF and permissions | `07.yml` |
| 08 | Report persistence and GITHUB_ENV | `08.yml` |
| 09 | Shallow checkout in main; alternate checkout modes | `09.yml` |
| 10 | Least privilege and pinned action | `10.yml` |
| 11 | Diagnostic and recovery baseline | `11.yml`, `labs/troubleshooting/` |
| 12 | Complete workflow | `.github/workflows/repository-inspection.yml` |

The templates are reconstructed learning checkpoints, not copies of the user's historical Git commits. They use the current pinned checkout reference. Milestone 09 is intentionally a separate experiment, not a replacement for the primary workflow. Milestone 10/11 use the integrated baseline. Optional earlier files are not needed. LFS and submodules are conceptual: they require actual LFS objects or submodule repositories, which are deliberately not included.

## Activate a lab safely

1. Ensure the final main workflow has been committed. Create a dedicated branch: `git switch -c learning-labs`.
2. Copy one template to `.github/workflows/active-lab.yml`. Keep the main workflow unchanged.
3. To run a new manual workflow on GitHub, its file must also exist on the default branch. To avoid placing experiments on the default branch, use a lab branch and change the copied lab's `workflow_dispatch:` trigger to `push:` before committing and pushing. The main workflow also runs on that push; inspect the lab's distinct workflow name.
4. Observe the lab logs. Replace the active lab with the corrected version when relevant. Remove the active lab on the lab branch after finishing; do not merge intentional failures.
5. Restore `main` with `git switch main`. Git retains your lab history. Reuse an existing branch rather than recreating it if needed.

For the workflow discovery failure (02), move ONLY the active lab from `.github/workflows/active-lab.yml` to `labs/active-lab.yml` and commit. The lab will not be discovered for that push; the main workflow still runs. Restore the active lab to its correct location. Its broken/fixed templates intentionally have equivalent content apart from the name.

## Troubleshooting lab index

Each pair `NN-broken.yml` / `NN-fixed.yml` is a complete workflow. Only activate one at a time. For the invalid YAML case (03), syntax failure is intentional. For insufficient permissions (12), reproduction depends on private repository access; do not change repository visibility. For missing history (10), the fixed case requires a parent commit.

| # | Failure | Expected evidence | Correction |
| --- | --- | --- | --- |
| 01 | Missing checkout | not a git repository | Checkout first |
| 02 | Wrong location | Lab workflow not discovered | Restore `.github/workflows/` |
| 03 | Invalid indentation | Workflow validation fails | Align job keys |
| 04 | Invalid action ref | Action resolution fails | Verified full SHA |
| 05 | Missing working directory | Shell cannot start | Existing directory |
| 06 | Missing script | File not found | Correct filename |
| 07 | Permission denied | Direct execution fails | `chmod u+x` or Bash |
| 08 | Invalid interpreter | Interpreter unavailable | Valid shebang |
| 09 | CRLF | Interpreter or syntax error | LF line endings |
| 10 | Shallow history | HEAD~1 unavailable | Fetch depth 2 |
| 11 | Relative path | File not found | Correct path |
| 12 | Token scope | Private checkout fails | `contents: read` |
| 13 | Failed command | Nonzero exit | Fix the command |
| 14 | Invalid checkout ref | Ref unavailable | Event-specific default |

## Production vs education

Retain least privilege, verified checkout, explicit Bash, syntax and revision checks, reusable scripts and necessary reporting. Remove redundant diagnostics when stable. Keep full history/sparse checkout only when needed. Report files are temporary; persistent artifacts and multi-job transfer are future topics. Do not run untrusted code with powerful credentials. Debug selectively; never print tokens or entire sensitive contexts.

## Checkpoints

Use a meaningful commit for each new feature and optionally tag that commit (e.g. `git tag milestone-01` at the actual milestone commit). These archive templates do not fabricate your past commit history. GitHub run logs are evidence of execution; a lesson being taught is not evidence of a successful run.
