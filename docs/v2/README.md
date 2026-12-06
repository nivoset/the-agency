# The Agency V2

A local-first, chat-centered IDE for an opened project folder. Reuse the existing Agency catalog, prompt lookup, and selectors for agents and groups.

## Workspace and interface

Use Vite for the frontend, Tauri for the local desktop shell, and CodeMirror 6 for editable Markdown and code. Put the file tree on the left and chat in the center. Files and diffs can open in tabs or a split. Opening a file and attaching it to chat are distinct actions. Support syntax coloring, folding, search, undo, and an explicit format command using the configured project formatter. Preserve drafts on navigation and show conflicts with external edits. Render Markdown and Mermaid, with syntax and rendering diagnostics linked to the fence. A semantic review can check whether a diagram agrees with its document.

Keep the right rail icon-only, with Blackboard, Runs, Checks, and Questions. Use accessible names, keyboard and hover labels, exposed selection state, and meaningful badges. Open one companion view at a time. /btw lives in a separate tab for read-only side questions. Preserve focus, drafts, and scroll position as background work proceeds. Group status announcements, provide a keyboard path out of CodeMirror, and include text equivalents for diagram content and diagnostics.

## Receptionist and routing

The receptionist has read access across the workspace, runs, questions, and board. It takes notes, explains progress, relays attributed replies, and forwards requests. Specialists perform the work. Detect topic changes on each turn and show a topic marker when a topic starts or returns. Preserve topic labels on saved exchanges.

An explicit @role or group mention resolves through Agency lookup. Prioritize relevant active agents and list other eligible agents or groups as alternatives. For a specific unaddressed question, route to the active owners or relevant specialists and show who was asked. Relay follow-ups to the relevant participants. Keep ambiguous recipients selectable.

The receptionist works from a checkpoint and uses temporary context while gathering an answer. Once a section is finalized, replace its working conversation in active context with notes covering decisions, open questions, actions, and source links. Retain completed Q&A in searchable history. Retrieve and surface relevant exchanges using embeddings and alignment with the current question and thread. Check current records before relying on historical status. Runs and decisions persist independently of receptionist context.

## Blackboard and questions

Share a core of versioned subjects, evidence, contributions, disagreements, and a control record for focus, dependencies, and dispatch. Profiles supply triggers, contribution rules, and outputs for planning, diff review, investigation, and live review. Preserve independent findings and challenges and revalidate them when the subject changes.

Questions has its own view where users can inspect, revise, discuss, and explicitly answer a question. A fresh reviewer sees only the recipient-facing wording and checks whether the decision and adequate answer are understandable. Revisions go through review again. Keep a branch's goal, state, dependencies, and latest evidence visible in Runs. Pause only dependent branches. Independent branches continue, and a response to the current question releases branches whose dependencies are satisfied. Follow-up discussion leaves the decision pending.

## Live checks and coding

Run configured checks on saved revisions. Group bursts, keep existing debt distinguishable from new findings, and show diagnostics immediately. Send a principal engineer the relevant code, check result, and project standard. Prioritize encapsulation and readable chunks. Review the diff at handoff even when hard checks pass. Cite concrete code and explain the smallest useful change. Track hard diagnostics and design findings separately so the right evidence closes each one. A stale passing check cannot clear a current finding.

Support direct TDD in the opened folder. Record the expected red test, implementation diff, and passing run. Treat the expected failure as part of its scoped red phase. An unexpected failure or one that persists after implementation is actionable.

## Delivery and validation

1. Package one target with a Node sidecar, Pi Durable, and local Ollama. Verify a real tool call. Use deterministic eligibility and workspace permissions, with a Tev or Jev-style advisory choice and a fallback for abstention. Start by evaluating local Tev. Keep optional hosted providers subject to explicit opt-in.
2. Exercise open folder → agent save → lint → principal note → bounded repair → verified rerun. Test a conflicting unsaved edit and a restart during a write. Use stable operation IDs and compare expected file revisions before replay. Serialize coding writes initially.
3. Use the same board engine for a plan revision and diff review. Test stale evidence, a challenged finding, and Markdown and Mermaid rendering.
4. Exercise a reviewed question blocking one branch while another continues, then resume after restart. Demonstrate attributed specialist routing, relevant Q&A recall, topic changes, and section compaction. Run keyboard and screen-reader checks in the target WebView.

The technical choices and scenarios are planning artifacts. Packaging, tool-call behavior, restart recovery, and accessibility require hands-on verification.

- [BDD capability map](../../feature/README.md)
- [Decision log](../decisions/index.md)
