# Skills carry no setup step; the issue tracker is optional

Four skills (`code-review`, `to-spec`, `to-tickets`, `implement-spec`) used to open by telling the user to run a separate setup skill that configures an issue tracker. That setup skill is not shipped here, so each of those flows dead-ended on its first line. Every skill that needs a tracker now treats it as optional and names a local fallback: specs and tickets under `.scratch/<feature-slug>/`, a ticket resolved by checking off its acceptance criteria.

## Considered Options

- **Ship the setup skill.** Rejected: it exists to write a global tracker config, which is one more moving part and a hard dependency for four skills that mostly run against local files.
- **Require a tracker.** Rejected: the common case here is a single repo on one machine, where a tracker is ceremony.

## Consequences

There is no global config to read, so each skill decides from the repo in front of it. Specs can end up in two places (tracker or `.scratch/`), and nothing enforces one. That is accepted: the fallback is visible in the skill body, not hidden in config.
