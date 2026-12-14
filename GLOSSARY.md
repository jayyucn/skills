# Skill Library

The top-level skills in this repo, the vocabulary they use to talk to each other, and the terms a session has to share before any of them can run.

## Language

**Skill**:
A directory holding a `SKILL.md` whose frontmatter names it and describes when to reach for it, plus any supporting files that skill reads.
_Avoid_: prompt, prompt template, plugin, agent

**Skill root**:
A directory a harness scans for skills, such as `~/.agents/skills` or `%USERPROFILE%\.agents\skills`. A skill only runs when its directory sits under a **Skill root** that the running harness reads.
_Avoid_: install dir, skills folder

**Invocation**:
How a **Skill** gets started. A user-invoked skill runs only when the human asks for it by name; a model-invoked skill may also be chosen by the agent on its own.
_Avoid_: trigger, activation, auto-run

**Seam**:
The public boundary a test observes behaviour through, without reaching inside. Agreeing the **Seam** up front is what keeps testing effort on the critical paths.
_Avoid_: test point, hook, entry point

**Frontier**:
Every decision, or every **Ticket**, whose prerequisites are already settled, and which can therefore be worked on right now.
_Avoid_: backlog, queue, next steps

**Tracer bullet**:
One thin end-to-end path that proves a slice works before the slice is widened. A **Ticket** is one **Tracer bullet**.
_Avoid_: prototype, spike, proof of concept

**Vertical slice**:
A cut through every layer of the system, schema to UI, that is demoable on its own. The opposite of a horizontal slice, which finishes one layer everywhere and demos nothing.
_Avoid_: increment, milestone, phase

**Wide refactor**:
One mechanical change whose blast radius fans across the whole codebase, so no **Vertical slice** can land green. Sequenced as expand, migrate, contract instead.
_Avoid_: big refactor, cleanup, rewrite

**Spec**:
The statement of the problem, the solution, the user stories and the decisions, written after the conversation and before the **Tickets**. It is not a plan of steps.
_Avoid_: requirements doc, PRD, design doc

**Ticket**:
A unit of work that delivers end-to-end behaviour, carries its acceptance criteria, and declares the **Tickets** that block it.
_Avoid_: task, issue, story

**Blocking edge**:
The declared dependency from one **Ticket** to another that must finish first. **Tickets** with no blocking edges sit on the **Frontier**.
_Avoid_: dependency, link, relation

**Feedback loop**:
A command that reproduces a bug and reports pass or fail in seconds, so a fix can be judged rather than argued. It is red-capable when it fails on this bug and only this bug.
_Avoid_: repro, test case, harness

**Handoff document**:
A dated file in `handoffs/` that lets a fresh agent pick up the work, pointing at the **Spec**, **Tickets** and commits rather than repeating them.
_Avoid_: summary, notes, transcript

**Ubiquitous language**:
The one word this project uses for each concept, recorded with the words it replaces. This file is where it lives.
_Avoid_: naming convention, terminology, vocabulary

## Decisions

Recorded in [`docs/adr/`](./docs/adr/).
