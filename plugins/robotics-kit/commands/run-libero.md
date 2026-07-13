---
description: Launch a LIBERO fine-tune/eval for an OpenVLA or SmolVLA policy on a chosen suite.
argument-hint: <openvla|smolvla> <spatial|object|goal|long>
allowed-tools: Read, Write, Bash
---

Set up and run a LIBERO experiment for: $ARGUMENTS

1. Confirm a GPU is visible and the RLDS LIBERO data for the requested suite is present. If either
   is missing, print the exact download/setup commands and stop -- do not fake a run.
2. Write a config into `configs/`: OpenVLA uses LoRA r=32, alpha=64; SmolVLA uses its defaults.
   Record seed and suite in the config.
3. Kick off training with logging; report the success-rate curve at each eval interval.
4. On finish: log the final success rate against the published reference (OpenVLA ~76%,
   OpenVLA-OFT ~97%) and push the checkpoint to the Hugging Face Hub.
5. Offer to update `evals/` with the achieved number as the new baseline -- ask before overwriting.

Label any number you did not measure this run as a reference, not a result.
