# Changelog

All notable changes to the Hogmacs Emacs configuration will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added
- Integrated `treesit-fold` (`global-treesit-fold-mode` with line counts) for syntax-tree folding, with tree-sitter grammar sources, `*-ts-mode` remaps, and `M-x my-treesit-install-grammars`.
- Integrated `ghostel` terminal emulator (with `ghostel-eshell` visual-command support and `evil-ghostel` Evil integration) on `SPC t`, replacing `vterm` and `eat`.
- Integrated `agent-shell-pi` (`M-x agent-shell-pi-start-agent`) to drive the local `pi` coding agent (with `~/src/mypi` extensions) via the `pi-acp` ACP adapter.
- Added `SPC o d` launcher (`my-agent-shell-in-directory`) with `my-agent-shell-directories` for launching agents in favorite directories, Projectile projects, or bookmarks.
- Bound `o` and `L` in `agent-shell-hq` sidebar and peek to switch outline layouts.
- Integrated `agent-shell-bookmark` to enable bookmarking and restoring `agent-shell` sessions from Emacs bookmarks.
- Bound `g h` in `agent-shell` and viewport buffers to jump to HQ sidebar via `agent-shell-hq-toggle-dwim`.
- Bound `l` in `agent-shell-hq` sidebar and peek to select/enter current session.
- Integrated `agent-shell-tramp` to seamlessly drive remote `agent-shell` sessions over TRAMP.
- Integrated `agent-shell-hq` with session switching (`SPC o p`), sidebar toggle (`SPC o h`), and automatic session titling via Claude Haiku.
- Integrated `agent-shell-knockknock` with `knockknock` for in-Emacs notifications on tool permissions and turn completion.
- Added `dired` configuration unbinding `SPC` in normal state to preserve global Evil leader functionality.
- Pinned `posframe` and `persp-mode` dependencies for `agent-shell-hq`.
- Defined `hogmacs` customization group (`defgroup`) for configuration options.
- Added `SPC o S` launcher to start a new `agent-shell` session (`agent-shell-new-shell`).

### Changed
- Configured `agent-shell-hq-layout` to default to `'host'` view grouping.
- Pointed `agent-shell-hq` straight recipe to `jtmoulia/agent-shell-hq` (`dev` branch).
- Pointed `agent-shell` straight recipe back to `xenodium/agent-shell` (`main` branch) now that OpenClaw support merged upstream.
- Pointed `SPC o h` launcher to `agent-shell-hq-toggle-dwim` for smart focus/toggle behavior.
- Enhanced `agent-shell-knockknock` notifications to display originating agent name (`OpenCode`, `Claude Code`) and session buffer title in alerts.
- Styled `knockknock` notifications with high-contrast Dracula border (`#ff79c6`), top-right frame anchoring (`posframe-poshandler-frame-top-right-corner`), larger SVG icons (36px), and extended 8s duration.
- Configured `agent-shell` default agent to OpenCode via `agent-shell-preferred-agent-config 'opencode'`, making `SPC o s` open/switch to OpenCode and `SPC o S` create a new OpenCode session.
- Configured `agent-shell-opencode-default-model-id` to `"deepseek/deepseek-v4-flash"` (ultra-low-cost, high-speed reasoning model).
- Configured Straight to prefer built-in Org (`straight-fix-org nil` and `straight-register-package 'org'`) to prevent shadowing built-in Org with upstream dev builds.
- Set `eldoc` to `:straight nil` to use the built-in Emacs version rather than building from ELPA.
- Specified `:group 'hogmacs` for `my-global-leader-key` and `my-local-leader-key` `defcustom` variables.
- Retargeted popper reference buffers from `*vterm*` to `*ghostel*`.

### Removed
- Removed `vterm` and `eat` terminal emulators in favor of `ghostel`.
- Removed `origami` folding in favor of built-in `hideshow` (`hs-minor-mode` in `prog-mode`), eliminating the `Package cl is deprecated` load warning.

### Fixed
- Added auto-reconnect recovery when remote ACP process restarts and signals "session not found" (`-32602`).
- Fixed remote `agent-shell` over TRAMP failing to communicate with ACP agents by enabling `direct-async-process` and `-T` (disabling remote PTY line discipline / echo).
- Protected `(require 'mu4e-contrib)` with `noerror` (`nil t`) to prevent load failures on modern `mu` / `mu4e` releases where contrib is omitted or merged.
- Fixed `agent-shell-hq-toggle` failing with uninitialized `persp-mode` table by enabling `persp-mode` on load.
- Fixed `agent-shell-hq` sidebar and peek capturing `SPC` (scroll-up) by unmapping `SPC` to preserve Evil global leader functionality.
- Fixed erratic font size resets on child frame / posframe creation by scoping `my-set-frame-font` to graphical non-child frames and using `default-frame-alist`.

## [2026-02-22]

### Added
- Modular tangling: split monolithic `init.el` into modular components (`lisp/core.el`, `lisp/completion.el`, `lisp/org.el`, `lisp/mail.el`) tangled directly from `README.org`.
- Doom-style leader key shortcuts (`SPC ,`, `.`, `/`, `TAB`, `SPC w` window, `SPC q` quit, `SPC n` notes, `SPC C` code, `SPC s` search).
- Added `auth-source-1password` integration to resolve credentials via `auth-sources`.
- Added `agent-shell` (ACP bridge for Claude Agent) bound to `SPC o s`.

### Changed
- Migrated completion framework from Ivy/Counsel/Helm to Vertico, Orderless, Marginalia, Consult, and Embark.
- Migrated `counsel-projectile` workflows to Consult + Projectile.
- Migrated Eshell history and clearing to Consult commands in insert mode (`my-eshell-consult-history`, `my-eshell-clear`).
- Moved `activities` workspace keybindings to `SPC W` to avoid conflict with `embark-act` on `SPC a`.
- Restored `gc-cons-threshold` to 8 MiB after startup hook while retaining 100 MiB during init.
- Scoped `delete-trailing-whitespace` to `prog-mode` on `write-file-functions`.
- Ensured all tangled modules include `-*- lexical-binding: t; -*-` headers.

### Fixed
- Fixed `org-super-agenda` `:custom` block swallowing general keybindings.
- Fixed `eshell` local leader keybindings failing on keypress due to non-interactive lambdas.
- Fixed `auth-sources` ordering to keep `1password` backend as fallback behind `.authinfo.gpg`.
- Fixed daemon and symlink path resolution in `my-lisp-directory`.
- Fixed `nyxt` argv quoting when launching from `my-start-and-connect-to-nyxt`.

### Removed
- Removed legacy Ivy, Counsel, AMX, and `helm-org-rifle`.
- Removed `gptel`, `mcp.el`, and `claude-code` in favor of `agent-shell`.
