# landpage-creator

Builds a landing page for a Di-Factory client from a guided interview: questions, photos,
logo and brand material in; one static page out, published (Vercel by default).

Two phases:

1. **By hand**: build real client pages in conversation, with the interview framework in
   `docs/`. Every question asked becomes part of the agent's script.
2. **As an agent**: package that framework as an independent agent that runs the interview
   with the client and produces and publishes the page.

It ships as a **skill**, `landing-builder`, for claude.ai, Claude Code and Codex. Install it
(full steps in `docs/INSTALL.md`):

```
/plugin marketplace add di-factory/landpage-creator
/plugin install landing-builder@di-factory
```

On claude.ai, upload `dist/landing-builder.zip` under Customize > Skills.

Decisions so far: `docs/DECISIONS.md`.
