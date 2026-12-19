# Changelog

## 1.1.2

- Recover missed AFK transitions and overdue reminders when chat restrictions end, without polling.

## 1.1.1 — 2026-12-15

- Declare compatibility with Retail 12.0.0, 12.0.1, 12.0.5, 12.0.7, 12.1.0, 12.1.5, 12.1.7 and 12.2.0 (PTR).
- Record maintainer-reported client testing across the 12.0–12.2.0 range; later patches remain unverified.
- No runtime Lua changes from 1.1.0.

## 1.1.0

- Target Retail 12.1.7.
- Deduplicate AFK transitions and cancel disabled reminders.
- Preserve user CVars; normalize whisper targets and respect restricted/secret chat state.
- Namespace internal functions, modernize chat API and correct installation and commands.
