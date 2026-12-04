# robotics-kit (plugin)

Reduce-to-practice toolkit for the code -> sim -> real-robot ladder. Every session tests its own
work against acceptance criteria before you see it.

## What you get
**Subagents** (`agents/`)
- `eval-runner` -- runs `evals/` with pytest, compares to baseline, blocks on regression.
- `protocol-linter` -- lints a PyLabRobot/Opentrons protocol for safety + sim-readiness + reduce-to-practice gaps.
- `sim-smoke-tester` -- proves a protocol/policy runs in sim before any hardware run.

**Commands** (`commands/`)
- `/new-repo <name> <goal>` -- scaffold a repo (CI, evals/, hardware/, acceptance-criteria README).
- `/reduce-to-practice <task>` -- turn a fuzzy task into acceptance criteria + controls + failure modes + eval stub.
- `/run-libero <openvla|smolvla> <suite>` -- launch a LIBERO fine-tune/eval, report vs the published number.
- `/demo-gif <video.mp4>` -- render a run video into a README-ready GIF.

**Hook** (`hooks/hooks.json`) -- `ruff check --fix` on the file you just edited (Python only).

**MCP** (`.mcp.json`) -- playwright (sim/browser), github (PRs/CI), hf (datasets/models).
Set `HF_TOKEN` and `GITHUB_PAT` (a GitHub personal access token) in your environment for the Hugging Face and GitHub servers.

## Install
```
claude plugin marketplace add di-omics/robotics-devkit
claude plugin install robotics-kit@robotics-devkit
```
Then per repo, add `.claude/CLAUDE.md` + `docs/PLAN.md` (see the kit `template/`).

## Notes
- `model:` on the subagents is `sonnet`; change to `opus`/`inherit` per agent if you want.
- The commands cite reference numbers (OpenVLA ~76%, OFT ~97%) as references, not results.
- If a `plr` MCP server is connected, `sim-smoke-tester` may use its simulation tools -- never a
  hardware-connected setup.
