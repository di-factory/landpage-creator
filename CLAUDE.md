# CLAUDE.md: landpage-creator

Read `README.md` and `docs/DECISIONS.md` before changing anything.

- Independent project: it does not depend on `dif-general-harness` or any other Di-Factory
  repo, even where that means rebuilding something.
- A landing page is one static HTML + CSS file with its images: no build step, no framework.
- Page text is in the language the client picks; code, prompts and docs are in English.
- Publishing defaults to Vercel; a project can choose other hosting.
- The product is the `landing-builder` skill in `plugins/landing-builder/skills/landing-builder/`
  (framework, questions and templates live there). Keep its frontmatter to `name` and
  `description` so it uploads to claude.ai; after a change run `claude plugin validate . --strict`,
  `scripts/build-skill-zip.sh`, and bump the version in `plugin.json`.
- Decisions are made with the `grilling` skill (rounds, numbered questions, a recommended
  answer each) and recorded in `docs/DECISIONS.md`.
- Skills in `.claude/skills/` come from mattpocock/skills (MIT, see
  `LICENSE-mattpocock-skills`); `.claude/skills/SOURCE.md` says which commit.
