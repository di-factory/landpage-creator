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
