# Decisions

Settled in grilling rounds with the owner. Newest last.

| # | Decision | Why |
|---|----------|-----|
| 1 | Build pages for real Di-Factory clients (several), not a sample business. | Real answers and photos shape the interview. |
| 2 | The client chooses the page language; it is a question in the interview. | Clients differ. |
| 3 | A page is one static HTML + CSS file with images. | Simple to generate, check and host anywhere. |
| 4 | The agent is independent of `dif-general-harness`. | Owner's choice: keep it standalone, even if parts are rebuilt. |
| 5 | Matt Pocock's skills (`grilling`, `to-questionnaire`, `prototype`, `to-spec`) live in this repo. | Used to drive the flow. |
| 6 | The interview talks to the client directly, in grilling style, under a framework we define. | The client holds the facts; the framework keeps it consistent. |
| 7 | Code lives in `di-factory/landpage-creator`. | Dedicated repo. |
| 8 | Hosting defaults to Vercel, chosen per project. | Free, fast; some clients host elsewhere. |
| 9 | Start with one pilot client the owner picks; the others follow. | One real case tests the framework. |
| 10 | In the pilot, each round is a message the owner forwards to the client; the owner pastes back answers and photos. | The client answers in their own words and time, as they will with the agent. |
| 11 | The interview runs in eight blocks, in order (see `docs/FRAMEWORK.md`). | The goal comes early because it decides what the rest must support. |
| 12 | A client may skip at most 3 blocks. | Flexibility without an empty page. |
| 13 | Anything missing gets marked placeholder text or stock photos; nothing goes to production until the client approves the finished page. | A complete draft sooner, nothing unapproved live. |
| 14 | Blocks 1 (Business), 2 (Goal) and 7 (Contact and legal) cannot be skipped. | Without them there is no page. |
| 15 | The interview starts in Spanish; the client can switch to English at any time. | Most clients write Spanish; the switch costs nothing. |
| 16 | Clients are anonymous in the repo (`client-01`, ...) and to the interviewer. | Avoids biasing the suggestions. |
| 17 | The whole interview asks at most 12 questions, 8 ideally: one per block, in two messages. | A client answers it from a phone in a few minutes. |
| 18 | Replaces 17. The interview goes step by step: the first message asks only what the client does (and where) and what the page should get visitors to do. | Each later question depends on the business type. |
| 19 | Five business types, each with its own questions: health and wellbeing, home and field services, professional services, shops and food, other. A type is added when a real client fits none. | A psychologist's page and a plumber's page need different things. |
| 20 | The second message confirms the type explicitly ("Entiendo que eres..."), as a question of its own. | Being understood matters more than one question saved. |
| 21 | About 4 messages of 2-3 questions, each chosen from the answers so far. About 9 questions; 12 is a soft cap, two or three over is fine. | Short messages get answers. |
| 22 | client-01 gets variant C, "booking first": a fixed side panel (photo, name, licence) and a booker that writes the WhatsApp message from two choices. Variants A and B are in commit 7c52020. | Owner's pick from three structurally different variants. |
| 23 | Placeholders carry the `ph` class ("Por aprobar"); while any remain, the page shows a draft banner. | The page itself says it is not ready for production. |
| 24 | When the client has no privacy notice, a basic draft is generated, marked as not legal advice, for the client to complete and review. | Health pages handle sensitive data; a link must exist before publishing. |
| 25 | From the client-01 simulation: question 1 asks the name; a booking goal is followed by "how do they book"; the interview ends by listing what is still missing, using the spare questions. | The name was never asked; grouped questions got partial answers; "agendar" needed a how. |
| 26 | The client reviews a private Vercel preview (not production) and answers "aprobado" or lists changes. | They see exactly what will go live. |
| 27 | Two rounds of changes are included; more is a new request. | A page must get finished. |
| 28 | client-01 gets a Vercel preview through the owner's Vercel connection. | Also tests the agent's publishing step. |
| 29 | Before building the agent, a second simulated client of a different type (client-02). | One example would teach the agent one profession. |
| 30 | From client-02: question 1 lists its parts (name, what you do, where) so none is dropped; health asks which cases they do not attend; contact asks days and hours. | The first answer was only a name; hours came without days. |
| 31 | When the client has no logo, the agent proposes three wordmark logos (`logos.html`) and uses one, marked for approval. | Clients ask us to design it. |
| 32 | A mental-health page whose professional does not attend suicide risk carries the national crisis line, recommended and approved by the client. | Visitors in crisis must find help even where the professional cannot give it. |
| 33 | The closing round offers fixed recommendations (crisis line, price wording, publish only the neighbourhood) answerable with "sí a todo". | client-02 settled six items in one reply. |
| 34 | When the client has no brand colours, the look question offers a choice of palettes (for example blue, green, warm) shown with the logo proposals. | client-02 rejected the colours we picked; one question up front saves a review round. |
| 35 | Every interview opens with a welcome note (message 0), signed by the person at Di-Factory who runs it: how long it takes, what to gather (logo, photos, contact, licence), "paso", the preview with 2 change rounds, English on request. | Clients arrive without photos or licence numbers (client-02); the note sets expectations before the first question. |
| 36 | The product is a skill, `landing-builder`, not a standalone agent: one folder (SKILL.md, framework, questions, templates) that turns the user's assistant into the builder. A hosted agent for clients without an assistant can come later. | Installs in claude.ai, Claude Code and Codex without a server. |
| 37 | The repo is a plugin marketplace (`di-factory`) holding one plugin, `landing-builder`; claude.ai gets the same skill folder as `dist/landing-builder.zip`. | One source for every tool. |
| 38 | The skill works in two modes: direct (the business owner talks to the assistant) and relay (an operator forwards the messages). | Clients with their own Claude can build their page; the team can still run it for others. |
| 39 | The framework and questions moved from `docs/` into the skill's `references/`. | The skill must carry them wherever it is installed. |
| 40 | From client-03, the first run of the packaged skill: a "call me" goal puts a call button first and WhatsApp second; the template supports both. | The template only knew WhatsApp. |
| 41 | Examples in questions never contain realistic phone numbers or addresses; an answer that matches an example is flagged for confirmation. | The plumber's "number" was the one from our example. |
| 42 | Emergency services lead with response time and hours, and get a "what do I do meanwhile" FAQ. | It is what someone with a leak is looking for. |
| 43 | Vercel review copies are created protected (Vercel Authentication on all deployments) before the first deploy; the skill says so. | The first deployment of a new project is production and its short address is public: client-01 to 03 were public for about a minute on 2026-12-18 until protection was turned on. |
