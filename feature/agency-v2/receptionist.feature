Feature: Receptionist routes questions and keeps concise topic notes

  @id-dispatch-003 @draft
  Scenario: Prioritize an active specialist in role suggestions
    Given a Product agent is active on the plan
    And the agency has another Product agent and a Product Review group
    When the user types "@product"
    Then the active Product agent appears first
    And the other Product agent and Product Review group appear as alternatives

  @id-dispatch-004 @draft
  Scenario: Relay a targeted question to the relevant active owners
    Given the current finding has an editor owner and an accessibility reviewer
    When the user asks about both editor behavior and keyboard access
    Then the receptionist forwards the relevant parts to the two specialists
    And it shows who was asked and attributes their replies

  @id-chat-001 @draft
  Scenario: Return to a prior topic with relevant history
    Given the chat moved from session storage to live review
    When the user asks why session storage was deferred
    Then the chat marks the return to session storage
    And the related exchange is available to open

  @id-chat-002 @draft
  Scenario: Finalize a section as notes
    Given a section contains completed answers and an open decision
    When the receptionist finalizes the section
    Then its active context carries the section notes in place of the working conversation
    And its completed exchanges remain searchable in Q&A history
    And the notes link to the pending decision

  @id-chat-003 @draft
  Scenario: Ask a side question while work continues
    Given a workspace run is active
    When the user asks a read-only question in the separate /btw tab
    Then the side tab shows the answer and its referenced evidence
    And the run continues without a new work request
