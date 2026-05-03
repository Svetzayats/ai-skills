# ai-skills

A collection of Claude Code skills for use in development workflows.

Currently contains skills copied from [Matt Pocock's skills repo](https://github.com/mattpocock/skills).

## Skills

- **grill** — Interviews you to produce structured context or ADR documents
- **plan** — Creates implementation plans for complex tasks
- **prd** — Generates product requirements documents
- **tdd** — Guides test-driven development, covering tests, mocking, refactoring, interface design, and deep modules

## Installation

```bash
git clone https://github.com/svetzayats/ai-skills
cd ai-skills
bash install.sh
```

The script symlinks each skill folder into `~/.claude/skills/`, so a `git pull` is enough to get updates — no reinstall needed.

**Verify:** Open Claude Code and type `/` — the skills (`grill`, `plan`, `prd`, `tdd`) should appear in the autocomplete list. If they don't, restart Claude Code so it picks up the new `~/.claude/skills/` directory.

## Usage

Skills are invoked in Claude Code with `/skill-name`. See each skill's `SKILL.md` for details.
