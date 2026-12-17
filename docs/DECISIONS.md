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
