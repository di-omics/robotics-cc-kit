---
description: Convert a task/assay/PR into acceptance criteria + controls + failure modes before any code is written.
argument-hint: <task, or paste a protocol>
allowed-tools: Read, Write, Grep, Glob
---

For the following: $ARGUMENTS

Produce:
1. Objective -- one sentence.
2. Acceptance criteria -- observable, testable, each with a numeric threshold. No vague verbs
   ("works", "improves", "handles"). If you cannot attach a number, the criterion is not done.
3. Controls -- the positive/negative controls or baselines that prove the result is not a fluke.
4. Failure modes -- the top 5 ways this fails in someone else's hands or on a robot, each with a
   concrete mitigation.
5. A checklist to work against, and a matching `evals/` test stub that encodes criteria from (2).

If the input is too vague to make testable, state exactly what is missing and ask for it rather
than inventing thresholds.
