---
name: tdd
description: Test-drive a feature, bug fix, or behavior change through small red-green-refactor cycles. Use for code behavior, but not for configuration or non-code changes such as documentation, CSS, or comments.
---

# Test-Driven Development

Develop one observable behavior at a time. Let tests specify what the system should do; do not use TDD as a ritual for adding tests after the implementation.

## Activation

Invoking this skill only loads TDD as the method for subsequent applicable work. It does not start an implementation, investigation, test run, or file change by itself. Wait for the human to request or delegate concrete work, then apply this skill to that work from that point onward.

If the human invokes this skill and requests implementation in the same message, the implementation request supplies the authorization and this skill supplies the method.

## When to use TDD

Use TDD for:

- A new feature
- A bug fix
- A behavior change

Do not use TDD for:

- A configuration change
- A non-code change, including documentation, CSS, or comments

If a task mixes these categories, test-drive the code behavior and handle the configuration or non-code portions outside the TDD cycle.

## Removing a feature

Feature removal should often use a reverse TDD flow:

1. Remove the feature from production code while leaving its tests intact.
2. Run the relevant tests and confirm they fail for the expected reason: they still specify the behavior that was intentionally removed. If they pass, investigate whether the feature remains reachable or the tests never exercised it.
3. Remove the tests that exist solely to specify the deleted feature, then run the relevant suite again and restore green.

Do not add or retain tests whose purpose is to assert that the removed feature is no longer present. Feature removal is a happy cleanup: it should remove obsolete production code and its tests rather than burden the suite with negative assertions about behavior the system no longer promises.

Preserve or update tests for behavior that remains supported. Do not delete unrelated coverage merely because it fails after the removal; treat such failures as evidence of a remaining dependency or regression.

## Before the first cycle

- Understand the requested behavior, existing test conventions, and the narrowest public boundary through which the behavior can be observed.
- Run the relevant existing tests to establish a clean baseline. If they already fail, distinguish pre-existing failures from the work at hand and report ambiguity before relying on the suite.
- Split the behavior into the smallest meaningful examples. Start with the simplest case that forces a useful production-code change.
- Test outcomes through stable public interfaces when practical. Avoid asserting private implementation details, call order, or internal structure unless those details are themselves required behavior.

## Red: specify one behavior

1. Add one focused test for the next behavior.
2. Run that test and observe it fail for the expected reason.
3. If it passes, the test is not driving a new behavior. Confirm whether the behavior already exists, then improve the example or choose the next missing behavior.
4. If it fails because of a typo, broken fixture, missing setup, or unrelated error, fix the test until the failure demonstrates the intended missing behavior.

For a bug, first reproduce the bug with a regression test. The failure should show the defect, and the same test should protect against its return.

## Green: make it pass

1. Make the smallest coherent production change that satisfies the failing test.
2. Do not add speculative capabilities, generality, or unrelated cleanup.
3. Run the focused test. Then run the relevant surrounding tests to check for regressions.
4. Do not weaken or delete a valid test merely to obtain green. Change a test only when the requirement or the test itself was wrong, and make that reasoning explicit.

Minimal means minimal in scope, not careless. The code must still meet the repository's normal correctness and quality expectations.

## Refactor: improve while green

With the relevant tests passing, improve names, remove duplication, simplify design, or reorganize code as justified by what now exists.

- Do not introduce new behavior during refactoring.
- Keep refactoring steps small and rerun tests after each meaningful change.
- If a test fails, return to the last known-green state or fix the refactor before proceeding.
- Refactor tests too when that improves clarity without obscuring the behavior they specify.

## Repeat and finish

Repeat red-green-refactor for the next smallest behavior until the requested change is covered. Keep each cycle narrow enough that a failure has an obvious cause.

At completion:

- Run the focused tests, the relevant broader suite, and the repository's applicable checks.
- Confirm the tests cover externally meaningful success, failure, and boundary cases without duplicating cases that add no confidence.
- Report the behaviors driven, the commands run, and any checks that could not be completed.

## Testing judgment

- Prefer real collaborators when they are fast and deterministic. Use fakes or mocks at slow, nondeterministic, or external boundaries, not merely to mirror implementation structure.
- Avoid excessive setup. Difficult-to-write tests are design feedback; consider simplifying the interface or separating responsibilities during a green refactor.
- Preserve determinism by controlling time, randomness, concurrency, network access, and other unstable inputs at appropriate boundaries.
- In legacy code, a characterization test may first capture relevant current behavior. Keep characterization separate from the test that specifies the desired change.
- A passing suite is necessary evidence, not proof. Review whether each test could fail for the intended reason and whether the implementation satisfies the actual requirement.

## Scope

This skill governs how separately authorized implementation work is performed. Invoking it alone does not grant permission to investigate or to change code, tests, dependencies, or repository configuration.
