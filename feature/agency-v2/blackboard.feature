Feature: Refine a subject with contributions and independent work

  @id-board-001 @draft
  Scenario: Preserve a review disagreement as the subject changes
    Given a finding and its challenge refer to a particular diff revision
    When the diff changes
    Then both contributions remain available
    And the board indicates that their applicability needs revalidation

  @id-ask-001 @draft
  Scenario: Review question wording before it is ready to answer
    Given a worker drafts a question with an undefined term
    When a fresh reviewer evaluates only the recipient-facing wording
    Then the ambiguous question is returned for revision
    And the revised wording is reviewed before it is ready to answer

  @id-ask-002 @draft
  Scenario: Resume only the relevant branch after restart
    Given a reviewed question blocks the storage branch
    And the editor branch can proceed independently
    When the IDE is restarted and the user submits the answer twice
    Then the storage branch resumes once
    And the editor branch remains independent

  @id-ask-003 @draft
  Scenario: Discuss the question before answering
    Given a question is ready to answer in Questions
    When the user asks why it matters
    Then the explanation identifies the affected branches
    And the question remains open until the user submits an answer

  @id-ask-004 @draft
  Scenario: Review revised wording before accepting an answer
    Given a question is ready to answer
    When its wording is revised
    Then the current version returns to review
    And an answer to the previous version leaves dependent branches waiting
