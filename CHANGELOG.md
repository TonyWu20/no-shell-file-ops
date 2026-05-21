# Changelog

## 0.1.0 — 2026-05-21

### Added

- Initial release. Extracted from `no-find-grep` v0.6.1 as an independent plugin.
- **Shell file-read detection:** blocks `sed -n`, `cat -A/-v/-vet/-e/-t`, `xxd`,
  `od` — enforcing use of the Read tool instead.
- **Shell file-edit detection:** blocks `sed -i`, `sd`, `python -c` with `open()`
  — enforcing use of the Edit tool instead.
- **PostToolUseFailure hook:** catches Edit tool "String to replace not found"
  errors and provides `additionalContext` hinting the agent to re-read the file.
- **SessionEnd counter:** reports how many commands were blocked during the
  session and cleans up the counter file.
- Uses `mkdir`-based portable mutex (no `flock` dependency, macOS compatible).
