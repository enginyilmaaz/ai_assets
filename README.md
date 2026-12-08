# ai_assets

Public catalog of reusable [Claude Code](https://docs.anthropic.com/en/docs/claude-code)
**assets** — company-agnostic, not tied to any product. Consumed by the AI tool apps as
a single git submodule (`src/assets`). This is the **public** half; the private superset
lives in a private downstream repository, which embeds this repo as its `public/` submodule.

## Layout

```
skills/    reusable skills (each a folder with SKILL.md); skills/hooks.json = skill-attached auto-trigger hooks
rules/     global CLAUDE.md rules — manifest.json (catalog) + rules/<id>.md (bodies) + preamble.md
hooks/     standalone hooks — manifest.json (catalog) + <id>/ (scripts)
agents/    Claude Code subagents — one <name>.md per agent (frontmatter: name, description, tools, model)
```

## Skills

| Skill | Command | Description |
|-------|---------|-------------|
| `analyze` | `/analyze` | Read-only code audit — Big-O complexity, anti-patterns, good patterns, A–F grade |
| `code-review` | `/code-review` | Coding standards review — naming conventions, practices, structure |
| `commit` | `/commit` | Git workflow — pull, stash, commit, push with smart conflict handling |
| `coding-conventions` | — (auto) | Proactive coding standards — naming, SOLID, design patterns, file/line limits |
| `devam` | `/devam` | Resume an earlier Claude Code session — list past sessions (title · last activity · project) and continue where you left off |
| `academic-report-generator` | `/academic-report-generator` | Academic/thesis Word document from a JSON spec — writing-guide layout, APA references, verify + render to PDF |
| `optimize` | `/optimize` | Performance optimization — O(n²)→O(n), N+1 queries, Map/Set, batching |
| `whatsapp` | `/whatsapp` | Read and send WhatsApp messages in a chat, on demand — pull what a team wrote, ask them a question, wait for the reply, send code and file attachments; every opening message is previewed before it is sent |

## Rules

Global instruction-file rules. `rules/manifest.json` is the catalog (`id`, `icon`,
`order`, localized name/description); each `rules/rules/<id>.md` is one `## Heading`
section a rules-manager app merges into `~/.claude/CLAUDE.md`.

## Hooks

Standalone Claude Code hooks. `hooks/manifest.json` is the catalog; each hook ships its
script under `hooks/<id>/` plus the `settings.json` fragment to install.
`voice-notify` is a Stop hook that plays a short notification sound when a tool-using turn
ends; `compact-context` is a SessionStart hook, matching the `compact` source, that prints
where the session transcript still holds the whole pre-compact conversation and what the
project state is right now.

## Agents

Claude Code subagents. Unlike rules and hooks there is no manifest — each `agents/<name>.md`
is auto-discovered from its own YAML frontmatter (`name`, `description`, and optionally
`tools` / `model`), the same way commands are. The management app installs them into
`~/.claude/agents/`.

| Agent | Description |
|-------|-------------|
| `dependency-drift-auditor` | Audits dependency consistency across a multi-repo workspace — version and pinning drift, overlapping ranges, foreign lockfiles, toolchain majors |
| `frontend-conventions-reviewer` | Reviews changed frontend files against the project's own conventions and precedent, judging only the lines the diff added |
| `i18n-auditor` | Audits translation files — whether a language is reachable at all, key parity, keys used but undefined, dead keys, translation coverage |
| `image-generator` | Delegates visual work (logo, icon, diagram, mockup, photoreal image) to an external coding CLI — prechecks backend login state — then renders and verifies the result |

## Consumption

The AI tool app mounts this repo at `src/assets` and install assets onto the machine
(skills → `~/.claude/skills/`, rules → `~/.claude/CLAUDE.md`, hooks → `~/.claude/hooks/`
+ `~/.claude/settings.json`, agents → `~/.claude/agents/`).
