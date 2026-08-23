# Changelog

All notable changes to the Hogmacs Emacs configuration will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added
- Integrated `agent-shell-hq` with session switching (`SPC o p`), sidebar toggle (`SPC o h`), and automatic session titling via Claude Haiku.
- Integrated `agent-shell-knockknock` with `knockknock` for in-Emacs notifications on tool permissions and turn completion.
- Pinned `posframe` and `persp-mode` dependencies for `agent-shell-hq`.
- Defined `hogmacs` customization group (`defgroup`) for configuration options.
- Added `SPC o S` launcher to start a new `agent-shell` session (`agent-shell-new-shell`).

### Changed
- Pointed `evil-collection` to `jtmoulia/evil-collection` (`agent-shell-hq` branch) for native `agent-shell-hq` Evil keybindings and `agent-shell` improvements.
- Configured `agent-shell` default agent to OpenCode via `agent-shell-preferred-agent-config 'opencode'`, making `SPC o s` open/switch to OpenCode and `SPC o S` create a new OpenCode session.
- Configured `agent-shell-opencode-default-model-id` to `"google/gemini-3.7-flash"` (fast, low-cost reasoning model).
- Configured Straight to prefer built-in Org (`straight-fix-org nil` and `straight-register-package 'org'`) to prevent shadowing built-in Org with upstream dev builds.
- Set `eldoc` to `:straight nil` to use the built-in Emacs version rather than building from ELPA.
- Specified `:group 'hogmacs` for `my-global-leader-key` and `my-local-leader-key` `defcustom` variables.

### Fixed
- Protected `(require 'mu4e-contrib)` with `noerror` (`nil t`) to prevent load failures on modern `mu` / `mu4e` releases where contrib is omitted or merged.
- Fixed `agent-shell-hq-toggle` failing with uninitialized `persp-mode` table by enabling `persp-mode` on load.
- Fixed `agent-shell-hq-peek` and `agent-shell-hq-toggle` keybindings being intercepted by Evil normal mode using `evil-make-overriding-map` and `evil-buffer-regexps`.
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
