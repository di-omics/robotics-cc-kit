# <Repo Name> -- robotics repo

Master plan and acceptance-criteria style live here -- read it first:
@docs/PLAN.md

## Mission
This repo is one rung on the code -> sim -> real-robot ladder. Ship a public trial-test with
acceptance criteria met and demonstrated (a GIF or a results table), not promised.

## Stack
- Python 3.11+, uv or poetry, pytest, ruff.
- CV: ultralytics YOLO, SAM.
- VLM: protocol/image -> structured JSON.
- VLA: OpenVLA / SmolVLA via Hugging Face LeRobot (PyTorch).
- Lab automation: PyLabRobot (browser sim first) + Opentrons (opentrons_simulate).
- Agentic: Sakana AI-Scientist-v2 fork; bio DBs (UniProt, NCBI/BLAST, PDB, ChEMBL, Addgene) as tools.
- CI: GitHub Actions; artifacts published to the Hugging Face Hub.

## Standard repo layout
    src/                 main code
    evals/               pytest eval harnesses (the house currency)
    hardware/            instrument, firmware, calibration, reproduce-on-another-deck notes
    .github/workflows/   test.yml, lint.yml, publish-hub.yml
    docs/PLAN.md    the master plan
    .claude/             config (this file + settings.json)

## Definition of Done (reduce-to-practice -- non-negotiable)
Every task and every README states, up front:
- Objective (1 sentence).
- Acceptance criteria (observable + testable, with numeric thresholds).
- Controls (what proves it is not a fluke).
- Failure modes + mitigations.
- For anything touching hardware or sim: report the sim->real (or clean->messy) drop and WHY.

## House rules
- Run `evals/` (and `ruff check`) before proposing a commit. Never commit on red.
- When you write a protocol, invoke the `protocol-linter` subagent before running it.
- Before any hardware run, invoke `sim-smoke-tester` and only schedule real hardware once sim passes.
- When you change a policy or model, invoke `eval-runner` and show the delta vs baseline.
- Prefer small, demonstrated wins over large, promised ones. Produce a GIF or table for the README.
- State assumptions and unknowns explicitly. If a claim is not tested, label it untested.
- Source every reagent, volume, temperature, time, and catalog number from the protocol.
  Never invent a protocol value; mark unknowns TODO/verify.
