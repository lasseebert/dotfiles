---
name: working-doc
description: "Creates and maintains a working document combining actionable tasks, a concise progress overview, and detailed findings. Use when explicitly asked to create or maintain a working doc."
disable-model-invocation: true
---

# Working Doc

Create and continuously maintain one Markdown working document for the current task when the person asks. Invoke explicitly with `/skill:working-doc`, optionally followed by a task description or document path. Creating a working doc does not authorize implementation or other actions beyond the person's request.

## Ownership and execution

- Always load the [tdd skill](../tdd/SKILL.md) when working-doc loads. Loading it does not authorize implementation. Apply it when the person requests implementation, even if that happens later.
- The Todo plan is for the person to use, not a queue for the agent to execute independently. The person initiates every bullet and may ask the agent to implement all or part of one.
- Do not seek a plan approval or handoff: the person chooses when and what to initiate. Continue maintaining the document as requested work progresses.
- The person handles all Git work. The agent may inspect Git history and state, but must not modify Git history or the index, create commits, fetch or pull from a remote, or push to a remote.

## Create or resume

- Use the document path supplied by the person. Otherwise, reuse an existing working doc clearly associated with the task. If neither exists, create it at the project root, or at the root of the specific app or package being changed in a monorepo, named `<issue-id>-working.md` using the task's actual issue identifier from the project management system (for example, `PROJ-123-working.md`). If the task has no issue identifier, use a descriptive task name instead. Ask only when the target location or task identifier is unclear.
- Read an existing document before editing it. Preserve relevant context and the person's edits; do not replace it with a fresh template.
- For a new document, populate the structure below from the current request and known context. Do not invent completed work or findings.
- Keep these three sections in this order. The todo list is the first content in the file, with no title or introduction above it.

```markdown
## Todo

- [ ] Concrete next action
  - [ ] Actionable subtask

## What has been done

- Nothing yet.

## Findings

### Context

- Task, scope, and relevant constraints.
```

## Clarify and plan

- Start by understanding the task and asking questions about material gaps in scope, behavior, constraints, and ownership. Research answerable questions first; do not repeat questions already settled in the conversation.
- Once the answers are sufficient, turn the full task into a short, ordered list of coarse, actionable outcomes in Todo. Cover dependencies and implementation without enumerating methods, field designs, scenario matrices, or individual checks. Keep changing implementation details and verification guidance in Findings; do not substitute a generic "wait for tasks" item for the plan.
- Mark unresolved decisions and blocked tasks explicitly. Keep settled decisions in Findings so the plan explains what to build and why.
- Planning does not authorize implementation. Wait for the person to initiate a bullet; do not add an approval or handoff step.

## Todo

- Use checkable, actionable bullets: `- [ ]` for pending work and `- [x]` for completed work.
- Prefer a few top-level bullets, each representing a meaningful chunk of work. Add nested subtasks only when they are independently useful to track; avoid speculative detail and test-by-test checklists.
- Testing, formatting, linting, and documentation updates are implicit requirements of every bullet. Never add them to the plan as separate tasks or subtasks. Before marking a bullet complete, run the relevant tests (if any), run the applicable formatting and linting checks, and check whether any documentation needs updating. Make necessary corrections and documentation updates, and verify that all applicable checks pass before marking the bullet complete. Code review is also implicit and never a plan item. Record relevant guidance, results, and gaps in Findings instead.
- Do not add a PR summary or handoff task. The person writes the PR description; maintain the working document's progress overview throughout the task.
- Keep completed items checked in place so progress remains visible. Check a parent only when its required subtasks are complete.
- Add, refine, or reorder tasks as understanding changes. Mark blocked work with its blocker and what would unblock it.
- Remove or label superseded tasks so abandoned work does not look pending or completed. Record consequential scope changes in Findings.
- Mark work complete only when there is evidence it is done. Distinguish implementation from verification when either remains outstanding.

## What has been done

- Maintain a short, human-readable overview of meaningful progress and outcomes.
- Mostly align it with checked todos, summarizing related work without duplicating the checklist.
- Put detailed observations and verification results in Findings. Correct earlier claims if later evidence changes them.

## Findings

This is the detailed information dump, primarily for agents continuing the work. Prefer completeness of relevant information over polished prose, while keeping it structured and easy to retrieve.

- Capture findings as they arise: observations, relevant code paths, constraints, decisions and their reasons, approaches tried, failures, verification results, open questions, and unresolved hypotheses.
- Organize with descriptive subheadings, bullets, tables, or fenced code blocks as appropriate. Add categories as needed rather than forcing every task into a fixed schema.
- Include precise file paths, symbols, source links, and commands/results when they help another agent resume without repeating the investigation.
- Distinguish confirmed facts from assumptions and hypotheses. Record what was actually verified, including failures and checks not run.
- Preserve useful negative results and rejected approaches with their reasons. If a finding becomes outdated, label it superseded or correct it without leaving contradictory claims presented as current truth.
- Keep relevant details, not indiscriminate raw logs. Reference large artifacts instead of copying them wholesale.
- Never copy secrets or raw sensitive data into the document. Respect source privacy boundaries; use safe references where permitted.

## Keep it live

The working doc is a live handoff, not an end-of-task report.

- Track only work relevant to the document's task: its outcome, implementation, decisions, blockers, and verification. Exclude unrelated session activity and changes to personal tools or workflows unless they materially affect that task. Instructions about maintaining the document govern how to write it; they are not themselves task progress.

- Update it immediately after each meaningful change, before moving to the next action: code changes, completed or newly discovered tasks, decisions, findings, test results, blockers, and scope changes all count.
- Update every affected section in the same pass. A code change may advance Todo, change the progress overview, and add implementation or verification details to Findings.
- Do not wait for the person to request an update, for a milestone, or for the end of the session. No rewrite is needed when nothing substantive changed.
- Before a handoff or final response, reconcile the document with actual work. Leave outstanding work, blockers, and verification gaps explicit.
- If the document cannot be updated, report that limitation rather than claiming it is current.
