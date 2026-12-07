# The Question Card

Use this when a team asks to use Claude Code. Ask the questions in order, one gate at a time. Write the answer next to the question.

**Scope, Plan, Prove, Own.** A good answer names a person, a file, a test, or a number. A vague answer says "it should be fine", "the team", "Claude handled it", or "we looked at it".

## Scope: Is this a good task for Claude Code?

| # | Ask | Listen for | Their answer |
|---|---|---|---|
| 1 | Why is this a good task for Claude Code, and what is the smallest useful version? | A kind of task and a small first version | |
| 2 | Which files, systems, and data can it touch, and which are off limits? | Named folders and a rule that blocks the rest | |
| 3 | What is the worst thing that could go wrong, and how would we notice? | A specific failure and a specific signal | |

## Plan: Has someone reviewed the approach before code is written?

| # | Ask | Listen for | Their answer |
|---|---|---|---|
| 4 | Who reviewed the approach before any code was written? | A named person and a written plan | |
| 5 | Does the change touch a risky area: login, data, deployment, public interfaces, or permissions? | A yes or no for each area, with extra review for yes | |
| 6 | What standards will Claude follow, and where are they written? | A short file kept with the code | |

## Prove: What check shows it works?

| # | Ask | Listen for | Their answer |
|---|---|---|---|
| 7 | What test or check shows this works, and can Claude run it itself? | A named command and a result | |
| 8 | Who other than the author reviewed the change? | A named reviewer and their comments | |
| 9 | What would show that it broke something after release, and how would we undo it? | A signal, and a way back | |

## Own: Who maintains it after it is merged?

| # | Ask | Listen for | Their answer |
|---|---|---|---|
| 10 | Who owns this code six months from now? | A named team in a file, not a hope | |
| 11 | How will we know whether it is creating debt? | Measures, not feelings | |
| 12 | Who approves exceptions, and where do concerns go? | A named approver and a named channel | |

