# client-03: interview answers (simulation, owner playing the client)

First run of the packaged `landing-builder` skill, in direct mode (the plumber talks to the
assistant). 10 questions in 5 messages, plus the welcome note. Type: home and field services.

| Block | Answer | On the page |
|---|---|---|
| 1 Business | Pedro, plumber, Guadalajara; name "Plomería Pedro" (our recommendation, accepted) | |
| 2 Goal | Calls; WhatsApp too (accepted) | "Llamar ahora" first, WhatsApp second |
| 3-4 Offer | Unclogging and leaks, Zapopan, emergencies 24 h, arrives in 1 hour | highlight "Urgencias las 24 horas" |
| 4 Prices, warranty | not given; "precio por teléfono, sin compromiso" accepted; warranty never answered | price FAQ; no warranty claim |
| 5 Trust | 8 years | reviews and work photos as placeholders |
| 6 Look | blue; "paso" on photos; logo proposals accepted | 3 proposals (`logos.html`), option 1 on the page |
| 7 Contact | 33 1234 5678 for calls and WhatsApp; Mon-Sat 8-19; emergencies 24 h | number marked to confirm |
| 8 Language | Spanish; domain not answered | free address by default |

## What the test taught the skill

- The template only knew WhatsApp. A "call me" goal needs a call button first: added to
  the template (`.btn-call`, `js-tel`).
- **The phone number is the one from our own example** (33 1234 5678). Examples with
  realistic numbers get copied: examples must use obviously fake ones (33 XXXX XXXX), and the
  number is marked "Por aprobar" until confirmed.
- Warranty was asked twice and never answered; the page makes no warranty claim. Fine.
- The services question set worked: emergencies, area and arrival time drove the page's
  headline. Arrival time had to wait for the closing round, because question 3 asked four
  things at once.
- The closing round with "sí a todo" again settled several items in one reply.
