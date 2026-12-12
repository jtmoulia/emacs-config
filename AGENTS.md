# Project Instructions

Hogmacs is a literate Emacs configuration driven by `README.org`.

## Workflow & Conventions

- **Literate Config:** All configuration code lives in `README.org`. Never edit `init.el` or files under `lisp/` directly as they are generated and gitignored.
- **Tangling:** After making changes to elisp code blocks in `README.org`, regenerate the configuration files by tangling:
  ```sh
  emacs --batch -l org --eval '(org-babel-tangle-file "README.org")'
  ```
- **Git Commits:** Make coherent, logical commits as you work rather than accumulating large batches of unrelated changes.

## Changelog Maintenance

Maintain `CHANGELOG.md` following the [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) format:

1. **When to Update:** Whenever modifying functionality (adding a package/binding, fixing a bug, refactoring config, updating dependencies, or removing obsolete settings), add an entry to `CHANGELOG.md` under `## [Unreleased]`.
2. **Categories:** Group changes under the appropriate subheadings:
   - `### Added` for new features or packages.
   - `### Changed` for changes in existing functionality or defaults.
   - `### Deprecated` for once-stable features being phased out.
   - `### Removed` for removed features or packages.
   - `### Fixed` for any bug fixes.
   - `### Security` for vulnerability fixes or credential handling updates.
3. **Commit with Changes:** Stage and commit updates to `CHANGELOG.md` alongside the corresponding code changes in the same logical commit.
