# Top-level skills are a curated subset, copied by hand from the upstream library

The 13 skill directories at the repo root are a working subset of the upstream library cloned at `skills/`, which is git-ignored. Only the subset is committed, because this repo is the daily install directory, not a mirror.

## Considered Options

- **Link the subset into `skills/skills/*`.** Rejected for now: junctions on Windows and symlinks elsewhere are one more thing to repair, and a `git pull` in the clone would silently change what runs.
- **Commit the whole library.** Rejected: it buries the dozen skills that actually get used under forty that do not.

## Consequences

The copies drift from upstream, and editing a copy makes it drift on purpose: `wait-what` already diverged, and ADR 0001 changed four skills' opening lines. Anything here that upstream later fixes has to be carried over by hand. Skills copied in must be checked for references to skills that are absent here, which is how `codebase-design` came to be copied in and how the setup step got removed.
