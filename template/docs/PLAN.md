# Robotics + Lab-Automation Plan

> This is the master plan referenced by every repo's `.claude/CLAUDE.md`. It carries the mission,
> the ladder, and the acceptance-criteria style into every session.
>
> This file ships as a TEMPLATE. Replace the `<EDIT>` blocks with your real rungs, dates, and
> numbers. Do not leave invented thresholds in place -- an untested number is a TODO, not a target.

## Mission
Climb the ladder from code to simulation to a real robot. Each rung is a public repo that ships a
trial-test whose acceptance criteria are met and demonstrated (a GIF or a results table), not
promised. The through-line is feedback control -> QC -> a senior-scientist benchmark with a
domain expert in the loop.

## The ladder (how every rung is built)
1. **Code.** The capability exists as tested code with an `evals/` harness. Green before it moves.
2. **Sim.** It runs end to end in simulation (PyLabRobot browser sim, `opentrons_simulate`, or a
   LeRobot/LIBERO rollout). Report the clean-run result.
3. **Real robot.** It runs on hardware. Report the sim->real (or clean->messy) drop and WHY it
   dropped. The drop, explained, is the deliverable -- not a hidden failure.

## Rungs
<!-- EDIT: replace with your actual repo ladder. One row per public repo. Keep it honest:
     status is one of PLANNED / CODE / SIM / REAL / SHIPPED. -->

| # | Repo | Capability (1 line) | Layer | Acceptance signal | Status |
|---|------|---------------------|-------|-------------------|--------|
| 1 | `<EDIT> cv-labware-detector` | Detect labware / wells / tips / meniscus from a webcam | CV | mAP + meniscus px error thresholds | PLANNED |
| 2 | `<EDIT> vlm-protocol-parser` | Protocol text/image -> structured run JSON | VLM | field-level exact-match on a held-out set | PLANNED |
| 3 | `<EDIT> vla-libero-baseline` | Reproduce an OpenVLA/SmolVLA LIBERO number | VLA | success rate vs published reference | PLANNED |
| 4 | `<EDIT> plr-sim-first` | A PyLabRobot protocol proven in browser sim | Lab/sim | sim run passes, deck state correct | PLANNED |
| 5 | `<EDIT> ...` | ... | ... | ... | PLANNED |
| 6 | `<EDIT> ...` | ... | ... | ... | PLANNED |
| 7 | `<EDIT> ...` | ... | ... | ... | PLANNED |
| 8 | `<EDIT> ...` | ... | ... | ... | PLANNED |
| 9 | `<EDIT> ...` | ... | ... | ... | PLANNED |
| 10 | `<EDIT> ...` | ... | ... | ... | PLANNED |

## Capability stack
- **CV:** ultralytics YOLO, SAM. Detection/segmentation of labware, wells, tips, meniscus.
- **VLM:** protocol or image in, structured JSON out. Judged on field-level accuracy, not vibes.
- **VLA:** OpenVLA / SmolVLA via Hugging Face LeRobot (PyTorch). Benchmarked on LIBERO suites.
- **Lab automation:** PyLabRobot (browser sim first, then a real deck) + Opentrons
  (`opentrons_simulate` first). QC gates before wet steps.
- **Agentic:** Sakana AI-Scientist-v2 fork; bio databases (UniProt, NCBI/BLAST, PDB, ChEMBL,
  Addgene) exposed as tools.
- **CI + artifacts:** GitHub Actions run ruff + pytest; releases publish to the Hugging Face Hub.

## Definition of Done (reduce-to-practice)
Non-negotiable. Every task and every README states, up front:
- **Objective** -- one sentence.
- **Acceptance criteria** -- observable, testable, with numeric thresholds.
- **Controls** -- positive/negative controls or baselines that prove the result is not a fluke.
- **Failure modes** -- the top ways this fails in someone else's hands or on a robot, each with a
  mitigation.
- **Sim->real drop** -- for anything touching hardware or sim, report the drop and the reason.

### Acceptance-criteria style (example)
Bad: "the detector works well on labware."
Good: "on the 200-image held-out set, tip-rack detection mAP@0.5 >= 0.90 and meniscus height error
<= 0.5 mm at 1x sim scale; measured against hand-labeled ground truth; negative control = empty
deck yields zero detections."

## Cadence
<!-- EDIT: set your real rhythm and demo day. -->
- Weekly: one demonstrated win per active rung (GIF or table in the README).
- Every claim is either tested (with the number shown) or explicitly labeled untested.

## House rules (mirrored in each repo's CLAUDE.md)
- Never commit on red. Run `evals/` and `ruff` first.
- Lint every protocol (`protocol-linter`) before running it.
- Prove it in sim (`sim-smoke-tester`) before scheduling hardware.
- Show the delta vs baseline (`eval-runner`) on any model/policy change.
- Source every protocol value from the protocol; never invent reagents, volumes, temps, or times.
