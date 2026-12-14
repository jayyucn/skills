---
name: implement
description: "Implement one ticket or one small piece of work in this session, from a spec, ticket, or the conversation. Use for a single ticket; for a spec with a graph of tickets fanned out across worktrees, use implement-spec."
disable-model-invocation: true
---

Implement the work described by the user in the spec or tickets.

This skill is the single-ticket path: one piece of work, one session, one branch. When the work is a spec with a graph of blocking tickets to be run concurrently across worktrees, use `implement-spec` instead.

If the user passes a ticket reference, fetch it (and its spec, if any) from wherever this repo keeps them, the issue tracker or `.scratch/<feature-slug>/`, and state its title before starting. If the reference is ambiguous, ask.

Call the Skill tool with "tdd" where possible, at pre-agreed seams.

Run typechecking regularly, single test files regularly, and the full test suite once at the end.

Once done, commit your work to the current branch.

Then call the Skill tool with "code-review" to review the work. Commit any fixes on top.
