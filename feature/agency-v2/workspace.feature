Feature: Edit project files alongside chat

  @id-edit-001 @draft
  Scenario: Preserve an unsaved draft when a worker saves the same file
    Given the user has unsaved edits in CodeMirror
    When a worker saves another version of that file
    Then the editor preserves the draft
    And offers a diff against the saved version

  @id-edit-002 @draft
  Scenario: Reach a folded diagnostic using the keyboard
    Given the diagnostic points to a folded line
    When the user opens Checks from the keyboard and activates the diagnostic
    Then the editor reveals the line
    And the user can return to Checks using the keyboard

  @id-board-002 @draft
  Scenario: Find a Mermaid syntax error while editing Markdown
    Given a Markdown document contains an invalid Mermaid fence
    When the user opens its preview
    Then the source remains editable
    And the diagnostic links to the fence
