---
okf_version: "0.2"
---

# tabularium knowledge bundle

[Open Knowledge Format](https://github.com/GoogleCloudPlatform/knowledge-catalog/blob/main/okf/SPEC.md)
(OKF v0.2) bundle of Git Sync, the Super Productivity plugin. Shared
knowledge lives in [../../phosh-toolkit/docs/index.md](../../phosh-toolkit/docs/index.md).
Change history is in [log.d/](log.d/), one file per entry, and up to
2026-12-22 in [log.md](log.md).

# Git Sync

* [Protocol](protocol.md) - Only the plugin writes main, Day Planner hands over on day-planner; the cycle prepare / sync / finish, stale hand-overs, error codes.
* [Guided setup](setup.md) - The page's click-through setup: GitHub's repository and token forms filled in by link, the repository picked from a list, the folder created and the first cycle run.
* [Report a problem](feedback.md) - The page's Report a Problem: an issue in this repository sent with a separate report token, or GitHub's issue form opened filled in; only the text, version and device.
* [Super Productivity facts](super-productivity-facts.md) - What the plugin relies on in Super Productivity 20.0.0: plugin API, node execution, manual-only sync, the local file provider.
* [Dependencies](dependencies.md) - None; Node for tests and the build.

# Decisions

* [GitHub's API instead of the git command](decisions/api-not-git.md) - The Flathub build cannot start a Node process and has no git: folder scripts inside Super Productivity, commits through the API.
* [One writer of main, a hand-over branch](decisions/branch-handoff.md) - Drive Super Productivity's own sync, plugin writes main, Day Planner hands over and sends again when stale.
