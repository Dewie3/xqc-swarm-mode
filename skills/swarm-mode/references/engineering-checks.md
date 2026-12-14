# Engineering checks

Read only the section that matches this run. These are instructions for the coordinating agent. They are not a mandatory workflow for every task.

## Clarify the decision, not implementation trivia

Inspect the authorized repo, existing docs and relevant inputs first. Separate facts the agent can learn from goals or tradeoffs only the user can decide. When the difference matters, ask for the observed outcome, affected audience, scope, or acceptable cost; offer a recommendation and explain the concrete consequence. Don't ask which test framework, how to wire state, or which helper files to start with when the repo already answers it.

A wider design interview is warranted only when the user asks to stress-test an idea or a consequential decision prevents safe progress. Start with decisions whose prerequisites are settled. Unblock later questions by resolving their dependencies first. Avoid revisiting settled choices. Work on independent, safe discovery while waiting when useful; keep irreversible work on hold. Record a durable design decision only when it is surprising or costly to reverse and the user has authorized the destination.

## Assemble work users can verify

Prefer the smallest end-to-end behavior you can prove. Name each job's observable outcome and what must land before it starts. Let independent jobs proceed; integrate the checked units in dependency order. Don't split UI, storage, and tests into disconnected chores if a narrow runnable slice through them would verify the behavior sooner. Conversely, separate independent visible assets, safe investigations, test matrix entries, or variant prototypes where isolation is real.

For a wide shared contract change, first identify callers and the backward-compatibility window. If necessary and in scope, add the new shape without breaking the old one, migrate small groups with per-group checks, then remove the obsolete path only after affected callers are verified. Do not preserve competing permanent paths when not required. Do not force this pattern onto a small fix or use it to justify unrelated cleanup. One actual output writer owns the integration point, including shared ports, files, databases, and program instances.

For a design prototype, answer a specific question with a disposable artifact in an isolated workspace, easy to run with the existing tools. Skip persistence unless it is part of the question. State that the prototype is not production acceptance. For a comparison, decide the measurable checks and how to choose before giving candidates the same constraints. Use anonymous outputs where aesthetics or prior bias matter. Do not combine incompatible designs simply to use every lane. Recheck the selected or integrated version; a candidate's earlier result does not sign off subsequent edits.

## Test the behavior and match cost to risk

Choose the nearest faithful observable boundary. Prefer what a user, caller, or tool sees in the actual app, public API, CLI, or real artifact. Reuse the repo's verified local checks and supported start/stop method. Check the active revision, data isolation, and local prerequisites before claiming a real-app result; cleanup only resources you started. Don't invent a new verifier or start a paid dependency unless called for and approved.

For explicit test-first work or a concrete bug with a cheap deterministic check:
1. Use a behavior assertion with an independent expected result, such as a specified value, known fixture, or contract. The test should survive internal refactors. Keep mocks at real external boundaries where the real dependency is unavailable, and do not call mock output product evidence.
2. Run the focused check before the fix. Confirm it fails on the intended symptom, not a broken fixture or unrelated environment problem. Then make the smallest fix that preserves surrounding behavior.
3. Rerun the same check, plus a nearby positive or negative control when it matters. With successive behavior slices, verify each before moving on. Don't weaken an assertion to make a bad result green.

Do not demand a fail-first test for an exploratory prototype, copy change, or a narrow change whose regression setup is disproportionately expensive. Use a focused smoke check, known-input comparison, or real manual walkthrough when authorized. If the exact environment is unavailable, report that and the strongest evidence available. Say explicitly if no red run, no real app run or no installed check happened. Do not keep rerunning a flaky or ambiguous result without changing the experiment and staying within the agreed budget.

## Review what matters, then report

Default to checking the requested change and its nearest consumers. For a consequential or explicitly deep review, pin base and candidate (including authorized uncommitted scope). Compare two separate questions:

- **Intent and correctness:** does it satisfy what the user asked for at the real boundary? Look for missed cases, changed contracts, and unrequested behavior. Record what follows from evidence, and mark differences that depend on an unresolved requirement.
- **Standards and maintainability:** does it match the actual repo's rules and leave ownership clear? Check unnecessary layers, duplicated logic, overgrown patches, and avoidable complexity. Identify a simpler credible fix when useful. Distinguish a real rule violation from a style preference. A passing behavior test does not settle maintainability.

On wide changes, identify the few invariants downstream users actually depend on and run the cheapest safe check against a real boundary. An independent non-author review is valuable for a shared contract, migration, cross-platform package, or a hard-to-reverse change when capacity permits. Keep the reviewer read-only and give them the same pinned scope, the intent and actual receipts. Dedup findings by cause. Separate confirmed defects, source-only concerns, and unknowns; don't give independent or full signoff when it did not occur. Don't silently fix findings on a review-only request.

For a long or multi-stage run, keep a short private record of actual scope/cap changes, decisions, evidence pointers and open gaps. Add a correction if a claim changes. Do not collect chat transcripts, secrets or credential-bearing logs. No mandatory file or status spam for small work; one final receipt is enough. Do not post, commit, or roll out the review record without separate authority.
