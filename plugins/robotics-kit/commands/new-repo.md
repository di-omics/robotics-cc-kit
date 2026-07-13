---
description: Scaffold a new repo with CI, evals/, hardware/ notes, and an acceptance-criteria README.
argument-hint: <name> <one-line goal>
allowed-tools: Read, Write, Bash, Glob
---

Scaffold a new repo for: $ARGUMENTS

Create:
- `src/__init__.py` and a minimal runnable entrypoint.
- `evals/conftest.py` plus `evals/test_acceptance.py` with a FAILING placeholder that encodes the
  acceptance criteria (an `assert False, "acceptance criteria not yet met: ..."` that names them).
- `hardware/README.md` (instrument, firmware, calibration, "reproduce on another deck" notes).
- `.github/workflows/test.yml` (ruff + pytest on push and PR) and `publish-hub.yml`
  (on tag: push artifacts to the Hugging Face Hub).
- `README.md` with the reduce-to-practice sections filled in from the goal:
  Objective, Acceptance criteria (numeric thresholds), Controls, Failure modes.
- `.claude/CLAUDE.md` adapted from this repo's conventions, with `@docs/PLAN.md` referenced.

Then: `git init`, `git add -A`, `git commit -m "Initial scaffold via /new-repo"`, and print the
acceptance criteria plus next steps.

Do NOT mark anything done: the placeholder eval must stay red until real work lands.
