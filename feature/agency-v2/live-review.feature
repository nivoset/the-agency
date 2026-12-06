Feature: Review changed code while work continues

  @id-live-001 @draft
  Scenario: Send an actionable diagnostic to the principal engineer
    Given a coding worker makes a burst of saves
    When the configured linter reports a new actionable finding
    Then CodeMirror shows the diagnostic
    And the principal engineer receives one finding with the relevant code and standard

  @id-live-002 @draft
  Scenario: Keep a finding open after a stale pass
    Given an open lint finding on the latest saved revision
    When a passing result arrives for an older revision
    Then the finding remains open

  @id-live-003 @draft
  Scenario: Escalate a failure that persists after the TDD red phase
    Given a coding run has recorded an expected failure for its new test
    When that test still fails after implementation
    Then the failure is available for principal-engineer review as actionable

  @id-live-004 @draft
  Scenario: Route an in-scope repair back to the active coding worker
    Given the principal engineer proposes a repair within the authorized run scope
    When the recommendation is confirmed against the current revision
    Then the active coding worker receives the repair
    And a passing check on the repaired revision clears the lint finding

  @id-live-005 @draft
  Scenario: Offer a repair for a human edit outside an active run
    Given a principal-engineer note concerns a human edit outside an active run
    When the user views the finding
    Then the user can request a repair
    And no repair begins before the request

  @id-live-006 @draft
  Scenario: Identify a duplicated rule at handoff despite passing checks
    Given a worker changed a caller to reproduce a rule owned by another module
    And all configured checks pass
    When the principal engineer reviews the diff
    Then the note links to the duplicated rule and its owner
    And explains a change that preserves behavior and improves encapsulation

  @id-live-007 @draft
  Scenario: Explain why a change is hard to read
    Given a changed function mixes validation, writes, and user messages
    When the principal engineer reviews it
    Then the note explains what obscures the operation
    And proposes a focused improvement that preserves behavior

  @id-live-008 @draft
  Scenario: Verify a design finding against the revised diff
    Given an open encapsulation finding and a revised diff with passing checks
    When the principal engineer confirms the caller uses the owning module's API
    Then the finding closes with the revised diff and check evidence
