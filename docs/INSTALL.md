# Installing and using landpage-creator

For anyone at Di-Factory who builds a client's landing page with this repo. Until the agent
exists, the flow runs in Claude Code: Claude interviews the client (through you), builds the
page and publishes a preview.

## 1. What you need

- **Claude Code**, in the terminal, the desktop app, or the web at claude.ai/code. Any of
  these works.
- **Access to the GitHub repo** `di-factory/landpage-creator` (ask the owner to add you).
- **Git**, if you work on your own computer.
- **A Vercel account**, only if you publish previews yourself (Vercel is the default host;
  a project can choose another).
- **A browser** to look at the pages. No Node, Python or build tools: a page is one HTML
  file.

## 2. Install Claude Code

On macOS or Linux:

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

Or with npm (Node 18 or newer):

```bash
npm install -g @anthropic-ai/claude-code
```

Then run `claude` once and sign in. Current instructions for Windows and other options are
at https://code.claude.com/docs.

**On the web instead:** open claude.ai/code, connect GitHub when asked, and start a session
with the `di-factory/landpage-creator` repo selected. Skip step 3.

## 3. Get the repo

```bash
git clone https://github.com/di-factory/landpage-creator.git
```

```bash
cd landpage-creator && claude
```

Claude reads `CLAUDE.md` and loads the skills in `.claude/skills/` (`grilling`,
`prototype`, `to-questionnaire`, `to-spec`) by itself; nothing else to install. To check,
ask Claude: "¿Qué skills tienes de este repo?"

To update later:

```bash
git pull
```

## 4. Build a page for a new client

Paste this to Claude to start (change the number):

> New client: client-03. Run the interview in `docs/FRAMEWORK.md` with the questions in
> `docs/QUESTIONS.es.md`. Write each message for me to forward to the client; I'll paste
> back the answers. Then build the page in `clients/client-03/` the way client-01 and
> client-02 were built, and record the answers and what we learned in `answers.md`.

What happens next:

1. **Interview.** Claude writes the welcome note (message 0, signed with your name) and
   message 1. You send it to the client (WhatsApp or email)
   and paste back the reply. About 4 to 6 messages, about 9 questions. The client can
   answer "paso" on up to 3 optional blocks, and "sí a todo" to accept the recommendations.
2. **Build.** Claude builds `clients/client-NN/index.html` and, when needed, `logos.html`
   (logo proposals) and `aviso-de-privacidad.html` (a basic draft, not legal advice).
   Anything the client did not give is a dashed box marked **"Por aprobar"**, and the page
   shows an orange draft banner while any remain.
3. **Review.** The client sees a preview and answers "aprobado" or lists changes. Two rounds
   of changes are included; more is a new request.
4. **Publish.** Only when no "Por aprobar" box is left and the client approved. Ask Claude to
   publish to Vercel (or the hosting the project chose).

## 5. Rules to keep

- **Clients are anonymous in the repo**: `client-01`, `client-02`... Their business name
  only appears in their own page.
- **Nothing goes to production** until the client approves the finished page.
- **Page text** is in the client's language (Spanish by default); code and docs in English.
- **New decisions** go to `docs/DECISIONS.md`; lessons from each client go to their
  `answers.md` and, when they change the interview, to `docs/QUESTIONS.es.md`.
- **Work on a branch** and open a pull request; the owner merges.

## 6. Where things are

| Path | What |
|---|---|
| `docs/FRAMEWORK.md` | Blocks, business types, message flow, rules |
| `docs/QUESTIONS.es.md` | The questions in Spanish, per business type |
| `docs/DECISIONS.md` | Every decision and why |
| `clients/client-NN/` | One folder per client: answers, page, logos, privacy draft |
| `.claude/skills/` | The skills Claude uses (from mattpocock/skills, MIT) |
