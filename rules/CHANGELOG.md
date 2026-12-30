# Changelog

All notable changes to the global rules catalog are documented here.

## [1.26.0] - 2026-12-30

### Added
- `verify-protocol` — never say a task is done without verifying it: reproduce the problem first, ask if you cannot, proceed without the reproduction only after about 15 minutes with no answer but then verify the result, and never say done when you cannot verify what you did at all.

### Changed
- `open-produced-files` — when the deliverable is a PDF, produce a real PDF file and never hand over an image of a page in its place; show the PDF beside its source when comparing versions.
- `compaction-transcript` — generalized beyond compaction: any time you would otherwise say you cannot find something established earlier in the session, search the transcript first and reload from it.

## [1.25.0] - 2026-12-18

### Added
- `change-impact` — before applying a DB- or backend-touching change the user asked for, lay out its full footprint (migrations/tables/columns/enums/indexes and the endpoints, event/RPC keys, denormalized copies and configs it touches) and wait for approval. A review gate, not an after-the-fact report.

## [1.24.1] - 2026-12-07

### Changed
- `work-ledger` — the ledger **is** deleted when the work is completely finished, like any other scaffolding, but only after it has been harvested: durable facts into memory, record into git history. It exists to carry work across a compaction or a new session, and once there is nothing left to carry the commits are the record. A ledger still listing open items is not finished work.
- `spec-files` — the ledger carve-out added in 1.24.0 is reverted; the delete-when-finished rule covers it after all.

## [1.24.0] - 2026-12-07

### Added
- `work-ledger` — write the work down as it happens: requested, done with dates, remaining, done-but-wrong, and the decisions taken on the user's behalf. Durable operational facts go to session memory the moment they are learned, and a secret value goes into neither the ledger nor memory — only a pointer to where it already lives.

### Changed
- `spec-files` — carved out the ledger, which the delete-when-finished rule would otherwise sweep away.

## [1.23.0] - 2026-12-01

### Added
- Rule: `craft-suite` (Craft suite — drive the installed app, don't generate a picture of it) — when the deliverable is a drawing, illustration, logo, icon, photo edit, page layout, UI design, 2D draft, 3D part, document, spreadsheet or motion graphic, the installed Craft App Suite comes before any AI image generation, because an AI raster is only a *picture of* a logo: no paths, no layers, no named dimensions, no editable text, nothing anyone can open and carry on from. The rule maps each deliverable to the app that owns it (VectorCraft, PhotoCraft, FigCraft, DesignCraft, CADCraft, SolidCraft, WordCraft, GridCraft, EffectCraft) and to that app's headless `*-cli`, so nothing needs a display. `<app>-cli commands` prints the command catalogue as JSON, to be read rather than guessed at, and `run` replays those ids from `--cmd 'id={json}'` or a JSON-lines script, making a multi-step edit one deterministic, reviewable run. `<app>-cli mcp` serves MCP on stdio for exploratory work, headless or `--connect`-bridged to a window already open, registered per session rather than permanently, since a permanent registration loads that server's tools into every later session. Automated runs are confined to the work folder, and the rule is explicit that the flag is not the same everywhere — the ArtCraft apps take `--automation-read-root` / `--automation-write-root`, SolidCraft takes `--allow-path` — so `--help` is read instead of assumed. The GUI's `--control <port>` JSON-lines channel is reserved for when the running app is the point, with the caveats that these are desktop apps falling back to a software rasterizer without a GPU and that `--help` is not universal. A window a run opened is closed again, and a window the person opened is never driven. Each app's own `/usr/share/doc/<app>/README.md` (plus `control-protocol.md` and `mcp.md` where shipped) is read before a first non-trivial run. A missing app is a question — stop and ask whether to install it or fall back — never a quiet downgrade into whatever else is at hand. AI raster generation remains the fallback for what genuinely cannot be drawn: photographs, textures, atmosphere, realistic scenes.

## [1.22.0] - 2026-11-18

### Added
- Rule: `new-file-naming` (Naming a new file — take the name from whatever already does the job) — a new file, class, helper, service or migration takes its name, folder and internal structure from the modules that already do the same job, not from a name the agent thought of; a coined name is a second convention and the second convention is the defect. Requires reading **several** siblings, because they carry a family of names rather than one, following the member whose job is closest, and naming the file the name and shape were taken from so the choice can be checked. Structure is covered as well as the name — placement, exports and wiring (barrel file, registration, startup call, DI) follow the precedent. Only when nothing comparable exists anywhere is it a genuine first creation, and then the agent **asks** — states that there is no precedent, proposes name and placement, and waits — because every later module has to copy or contradict that first name. A convention that cannot be derived from the siblings is reported as such instead of guessed.

## [1.21.0] - 2026-11-17

### Added
- Rule: `compaction-transcript` (Compaction — the pre-compact conversation is still on disk) — compaction drops the conversation body from the context window, but the session's own transcript on disk still holds every message from before it, at `~/.claude/projects/<cwd-slug>/<session-id>.jsonl`, for as long as `cleanupPeriodDays` keeps it. So a detail that was already established earlier in the session — a file path, an ID, where a credential lives, a decision the user made, an approach they rejected — is never guessed, never asked for a second time and never re-derived: it is searched for in that file. The rule's hard limit is that the file is never read whole, by the agent or by a subagent, because it runs to tens of megabytes and loading it undoes the compaction in one shot; the search is bounded on both ends (`grep -h -i -- '<term>' "$T" | tail -15 | cut -c1-300`) and the term is narrowed before the window is widened. `compact_boundary` lines and their `compactMetadata` say how far back to look, not where to start reading forward. A recovered detail is named as recovered, in one line, so it is not mistaken for something remembered. The companion `compact-context` hook prints the exact path right after every compaction.

## [1.20.0] - 2026-11-09

### Changed
- Rule: `chrome-extension-device` — narrowed back to what it is for, and renamed to **Chrome extension — use the browser on this computer**. The remote-machine half (naming a machine, resolving it against the `Host` aliases in `~/.ssh/config`, normalised name matching) is gone: it belonged to a separate piece of work and made the rule argue for something it was never asked to do. What remains is the original point — the extension connects every Chrome on the account, so identify the one on the computer this session runs on, by `onThisComputer` or a host-name match, never by `isLocal`, and ask when nothing resolves. **New first clause: when the extension is not installed or no browser is connected, say nothing** — do not report it as a missing capability, do not offer to install it, do not probe its MCP server; the rest of the rule applies only when the extension is actually in use. The heading changed, so an installed copy is not replaced in place.

## [1.19.0] - 2026-11-06

### Added
- Rule: `agent-home-protected` (The agent's own home directory — never delete or rename it) — `~/.claude` and `~/.codex` are the directories the agent is running out of: the session transcript, shell snapshots, plugins, skills, agents, MCP configuration and credentials. Renaming one mid-session pulls the ground out from under that session and the restore step never runs. The rule forbids deleting, renaming or moving them on the agent's own initiative and forbids writing such a step into a subagent's instructions; empty-machine behaviour is verified with a fake home under the temp folder instead. An explicit user request takes two confirmations in a row — an arithmetic question, then a typed confirmation word — and the agent states what will be removed before asking. Installing into the directory or editing a file inside it on request stays ordinary work.

## [1.18.0] - 2026-11-06

### Added
- Rule: `test-infrastructure` (Test infrastructure — ask before introducing it) — before writing a test or adding a framework, check whether the project already has test infrastructure: a test script, a runner among its dependencies, a test folder, a CI step. When it has none, stop and ask before standing up a runner, a test script or a first test, and do not write a test-first plan for such a project until that is answered. When it already tests, use what is there without asking. The reason is cost rather than principle: on a small change the harness takes longer than the change, and that is the user's time to spend.

## [1.17.0] - 2026-11-05

### Changed
- Rule: `chrome-extension-device` — the rule now covers reaching a remote machine on purpose, not only staying off one by accident, and its heading changed from *drive the browser on this computer, never another machine* to **Chrome extension — drive the browser on the machine you mean**. This computer is still the default target, but a machine the user names is the target and reaching it is the point: the name is resolved against the connected browsers and against the `Host` aliases in `~/.ssh/config`, and the machine being driven is stated before the first action, because the window opens on a screen the agent cannot see. Name matching is normalised — case folded, separators ignored, and a trailing machine-type suffix such as `-pc`, `-win` or `-laptop` dropped — because an exact match turned out to be the exception rather than the rule on a real account, where none of thirteen aliases matched a connected browser's display name literally while one pair differed only by such a suffix. An SSH alias is explicitly not evidence that the extension is connected on that machine: when a named machine has no connected browser the rule says so and lists what is connected, instead of falling back to another machine.

## [1.16.0] - 2026-11-05

### Added
- Rule: `chrome-extension-device` (Chrome extension — drive the browser on this computer, never another machine) — the Claude in Chrome extension connects every Chrome signed into the same account on every machine, so a browser action goes to whichever browser the session is pointed at and can open a tab on somebody else's screen. The rule calls `list_connected_browsers` before the first browser action, refuses the default (which is only *the browser picked last* — account state, not a statement about this machine), and selects by evidence: `onThisComputer` when exactly one entry has it, otherwise the entry whose `name` equals this machine's host name. `isLocal` is explicitly ruled out as evidence — it only means the operating system matches, so on an account holding several machines of the same OS it is true for all of them — and an absent `onThisComputer` is read as *unknown*, not *no*. Written against a real account with six browsers connected across four machines, where no entry carried `onThisComputer` at all and three carried `isLocal`. When nothing matches, the rule asks instead of guessing; a tab that did not appear on this screen stops the run rather than continuing on the wrong browser.

## [1.15.0] - 2026-11-04

### Added
- Rule: `open-produced-files` (Produced files — open them, don't just print a path) — when a run produces a file whose point is to be looked at (a design or HTML page, a PDF, a report, a generated image or diagram, a chart, a requested screenshot), open it on the user's screen instead of only naming its path: a PDF in a real PDF application rather than a browser tab, everything else visual in the browser, office documents in the system default handler. The application is resolved from the machine (what is installed and registered) rather than assumed, because a browser is commonly the registered handler for `application/pdf`. The process is always detached (`setsid -f` / `open` / `start ""`) so it neither blocks the session nor dies with the terminal, the absolute path is still printed in one piece, only the deliverable is opened (one window per file, no intermediate artifacts, never twice), and nothing is opened at all without a desktop session — no `DISPLAY`/`WAYLAND_DISPLAY`, over SSH, in a container or in CI.

## [1.14.0] - 2026-10-22

### Added
- Rule: `security-findings` (Security findings — report first, never fix on your own) — when a security problem turns up (hardcoded credential, injection/XSS, auth bypass, permissive ACL, vulnerable dependency, leaked key), report what it is, where it is and what it enables, then ask before fixing it. Applies to incidental findings and to one-line fixes alike, and must not turn the task into an unrequested security sweep; acting without asking is allowed only when the user already asked for security fixes in that session.

## [1.13.0] - 2026-10-04

### Changed
- Rule: `alternative-designs` — alternatives are now grounded in the real product instead of a made-up pseudo UI: study its theme, components and screens from the codebase, browse the running app when it is up locally (ask before starting it), take the logo and brand assets from the project itself (never invent them), and render every option inside the product's real shell. The 5+ alternatives vary layout, hierarchy, interaction and density within the product's visual identity unless a new direction is requested. The heading is unchanged, so re-adding the rule replaces an installed copy in place.

## [1.12.0] - 2026-09-28

### Added
- Rule: `spec-files` (Specs — ask where they live, delete them when the work is done) — before writing a spec / plan / design document, ask whether it belongs in the session's temporary folder or in the project repo, with **repo as the pre-selected default**; once the work it describes is completely finished, delete the spec wherever it was written, including from the repo as a separate cleanup commit, and never leave a stale spec behind for finished work.
- Rule: `test-artifacts` (Test artifacts — clean up whatever a test run leaves behind) — after any Playwright or equivalent test run, automatically delete `test-results/`, `playwright-report/`, traces, videos, screenshots, `.last-run.json` and temp copies even when the run failed or was cancelled; also kill the background test / report-server processes and close every browser session, keeping an artifact only when it was asked for or IS the deliverable.

## [1.11.0] - 2026-09-27

### Added
- Rule: `package-manager` (Package manager — match the project, never mix) — detect the package manager a project already uses from its lockfile / `packageManager` field / CI commands and stay on it; never run `npm` in a yarn, pnpm or bun project, never leave a second foreign lockfile (e.g. a `package-lock.json` next to `yarn.lock`), and ask when a project has nothing to go by. Applies to every ecosystem, not just Node.

## [1.10.0] - 2026-09-17

### Added
- Rule: `form-inputs` (Form inputs — errors only under an input) — no helper/hint/description text under inputs and no long placeholder explanations; the space under an input shows only the field's validation error, and only while the field is in error.
- Rule: `alternative-designs` (Alternative designs — show them live, step by step) — present alternative designs live on localhost via the Superpowers brainstorming visual companion: at least 5 genuinely different styles, built step by step like in Figma, with every screen and every collapsed element's content shown.
- Rule: `artifact-approval` (Artifacts — never create one without approval) — never create, publish or update an Artifact without asking first and getting explicit approval; until then, deliver in the terminal or as a local file.

## [1.9.0] - 2026-07-26

### Changed
- Rule: `git-push` (Git branch push safety) — simplified to "always commit/push via the commit skill." The detailed branch-push logic (dev is the default target, single-branch repos push directly, non-dev pushes re-confirmed even when explicitly named) now lives in the `commit` skill.

## [1.8.0] - 2026-07-26

### Removed
- Rule: `notify-summary` — retired. The `voice-notify` hook now plays a fixed notification sound (`notification.mp3`) instead of edge-tts, so there is no per-turn `.turn-summary` to write; the CLAUDE.md "Notifications" section was simplified to match.

## [1.7.0] - 2026-07-24

### Added
- Rule: `notify-summary` (Task-completion voice summary) — at the end of every tool-using turn, write a one-line topic + task-type summary to `~/.claude/hooks/.turn-summary`; the `voice-notify` hook speaks it (topic + type, e.g. "ERP log araştırması tamamlandı") and falls back to the conversation title if absent.

## [1.6.0] - 2026-07-22

### Added
- Rule: `git-token-scope` (Git tokens — scoped injection, never clobber global auth) — when a task needs a token for one repo, inject it per-command (`git -c http.extraHeader=…`, or a one-off `https://<token>@github.com/…` URL) instead of `gh auth login` / `gh auth refresh`, which overwrite the machine's global GitHub credential and can silently break access to every other repo.

## [1.5.0] - 2026-07-21

### Added
- Rule: `design-standards` (Design & build — full-stack, modular, clean and on-brand) — when you design or build, cover both backend and frontend as one coherent whole, keep the architecture modular and best-practice, make deliverables clean/professional/modern, match the existing system's colors and visual identity, and use realistic (non-absurd) examples.

## [1.4.0] - 2026-07-21

### Added
- Rule: `coding-conventions` (Coding conventions — follow them when writing code) — when writing or editing code, follow the project's coding conventions (naming, file/folder placement, style, idioms) and apply the `coding-conventions` skill if available.

## [1.3.0] - 2026-07-21

### Added
- Rule: `respect-structure` (Understand before acting — respect existing structure) — before working in an unfamiliar system, first map it (folder structure, search, related skills), stay within its existing folder structure and naming conventions, and reuse existing components instead of duplicating or breaking the overall design.

## [1.2.0] - 2026-07-17

### Added
- Rule: `local-tools` (Tools — install locally, never system-wide) — install any tool/package a task needs into the project's `tools/` folder instead of the system; keep it gitignored; ask the user whether to delete it once the task is done.

## [1.1.0] - 2026-07-16

### Added
- Rule: `git-push` (Git branch push safety) — only push to `dev`; never push to a non-dev branch without explicit confirmation; single-branch repos (e.g. only `main`) are exempt.

## [1.0.0] - 2026-07-12

### Added
- Initial catalog seeded from the maintainer's global `~/.claude/CLAUDE.md`.
- Rules: `language` (default Turkish replies), `skills` (prefer skills; commit/push via the commit skill), `safety` (ask before out-of-project file changes).
- `manifest.json` catalog with per-rule localized (EN/TR) names and descriptions.
- `preamble.md` (`# Global Preferences` header).
