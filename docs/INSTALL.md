# Installing the landing-builder skill

`landing-builder` is a **skill**: a folder of instructions, questions and page templates
that any skills-capable AI assistant loads. Once installed, the assistant interviews the
business owner (or you, relaying for a client), builds a one-page website with a WhatsApp
booker, and takes it through review. It is not a separate program or server.

Pick the section for the tool you use. After installing, start with:
**"Quiero crear la página web de mi negocio"** (or "Build a landing page for a client").

## claude.ai (web, desktop or phone app)

For anyone with a Claude account, including clients building their own page.

1. Get `landing-builder.zip` (from this repo's `dist/` folder, or from Di-Factory).
2. Turn on code execution: **Settings > Capabilities > "Code execution and file creation"**.
   On Team or Enterprise plans an owner enables it, and skills, under Organization settings.
3. Open **claude.ai/customize/skills/yours**, click **Add**, then **Upload skill**, and drop
   in the zip.
4. Start a new chat and say what you want. Attach photos and your logo straight into the
   chat when Claude asks for them. The page comes back as files you can download.

Available on Free, Pro, Max, Team and Enterprise plans (per Claude's docs, December 2026).

## Claude Code (terminal, desktop app, or claude.ai/code)

For Di-Factory's team and technical users. While the repo is private, you need read access
to `di-factory/landpage-creator` and git credentials on your machine (an SSH key, or run
`gh auth login` then `gh auth setup-git`).

In a Claude Code session:

```
/plugin marketplace add di-factory/landpage-creator
```

```
/plugin install landing-builder@di-factory
```

Or from your shell:

```bash
claude plugin marketplace add di-factory/landpage-creator
```

```bash
claude plugin install landing-builder@di-factory
```

Claude uses the skill when you ask for a landing page; you can also call it as
`/landing-builder:landing-builder`. Check it is there with `claude plugin list`.

Pages are written to `clients/<slug>/` in the folder where you run Claude Code.

## Codex (OpenAI)

Codex reads the same plugin marketplace format. Untested by us; the same layout installs
this way for other published skill repos:

```bash
codex plugin marketplace add di-factory/landpage-creator
```

```bash
codex plugin add landing-builder@di-factory
```

Without plugin support, copy the folder `plugins/landing-builder/skills/landing-builder/`
into the skills folder your Codex version reads (see Codex's documentation on skills).

## Other tools

Any assistant that supports Agent Skills (a folder with a `SKILL.md`) can use the same
folder: `plugins/landing-builder/skills/landing-builder/`.

## Updating

- Claude Code and Codex: plugins update from the repo (`/plugin` shows updates).
- claude.ai: upload the new `landing-builder.zip` to replace the old one.

## For maintainers

| Path | What |
|---|---|
| `plugins/landing-builder/skills/landing-builder/SKILL.md` | The skill's instructions |
| `.../references/framework.md` | Blocks, business types, message flow, rules |
| `.../references/questions.es.md` | The questions in Spanish, per business type |
| `.../templates/` | Page and privacy notice templates |
| `.claude-plugin/marketplace.json`, `plugins/landing-builder/.claude-plugin/plugin.json` | Plugin packaging |
| `scripts/build-skill-zip.sh` | Rebuilds `dist/landing-builder.zip` for claude.ai |
| `docs/DECISIONS.md` | Every decision and why |
| `clients/client-NN/` | Worked examples from the simulations |

After changing the skill: run `claude plugin validate . --strict`, rebuild the zip, bump
`version` in `plugin.json`, and record lessons in `docs/DECISIONS.md`.
