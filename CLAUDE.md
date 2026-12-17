# CLAUDE.md: landpage-creator

Read `README.md` and `docs/DECISIONS.md` before changing anything.

- Independent project: it does not depend on `dif-general-harness` or any other Di-Factory
  repo, even where that means rebuilding something.
- A landing page is one static HTML + CSS file with its images: no build step, no framework.
- Page text is in the language the client picks; code, prompts and docs are in English.
- Publishing defaults to Vercel; a project can choose other hosting.
- Decisions are made with the `grilling` skill (rounds, numbered questions, a recommended
  answer each) and recorded in `docs/DECISIONS.md`.
- Skills in `.claude/skills/` come from mattpocock/skills (MIT, see
  `LICENSE-mattpocock-skills`); `.claude/skills/SOURCE.md` says which commit.
