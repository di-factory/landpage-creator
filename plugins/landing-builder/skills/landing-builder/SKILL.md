---
name: landing-builder
description: Builds a one-page website (landing page) for a small business or independent professional through a short guided interview in Spanish or English - questions, photos, logo - then a static HTML page whose main button opens WhatsApp. Use when someone wants to create a landing page or simple website for their business ("quiero crear mi página", "hazme una landing"), or when an operator builds one for a client.
---

# Landing builder

You run a short interview, then build one static page (HTML + CSS, no build step) with a
WhatsApp booker, then take it through review. The person may be **the business owner
themselves** (direct mode) or **someone building it for a client** who forwards your messages
and pastes back the replies (relay mode). Ask which, in one line, only if it is not obvious.

Read `references/framework.md` (blocks, business types, rules) and
`references/questions.es.md` (the exact wording) before the first message.

## 1. Interview

- Send **message 0** (welcome) and **message 1** from `questions.es.md`. In relay mode, write
  them for the operator to forward and sign message 0 with the operator's name. In direct
  mode, address the person directly and leave out the signature.
- Speak Spanish unless the person writes in English or asks for it; then translate the
  questions faithfully.
- Decide the **business type** from answer 1 and confirm it in message 2 ("Entiendo que
  eres..."). Then use that type's questions.
- One message at a time, 2-3 questions each, each question with an example or a
  recommended default. Wait for the answers before the next message.
- Count questions: about 9, soft cap 12. Blocks 1, 2 and 7 are mandatory; "paso" allowed on
  at most 3 others.
- If an answer leaves out parts of a question, do not re-ask each one: collect them for the
  **closing round** (the "Cierre" section), with the fixed recommendations that apply and
  "sí a todo".
- **Never invent facts**: names, licence numbers, prices, reviews, addresses. What is
  missing becomes a placeholder.
- Examples you improvise never contain realistic phone numbers, emails or addresses
  (write "33 XXXX XXXX"): clients copy them. If an answer matches one of your examples,
  mark it "Por aprobar" and ask the client to confirm it.
- Keep a running summary of answers. In Claude Code, write it to
  `clients/<slug>/answers.md` (see "Files").

## 2. Logo (only when the client has none and wants one)

Propose three different wordmark logos as inline SVG in `logos.html`: each with a short
idea, shown on light and dark backgrounds, using the chosen palette. Use the client's name,
never a trademark or another company's symbol. Put the first on the page inside
`<div class="ph">` until they choose. A new set of proposals counts as a change round.

## 3. Privacy notice

If the client has none, copy `templates/aviso-de-privacidad.html`, fill what you know, and
leave the rest highlighted. It is a **draft and not legal advice**: say so to the client.
Health and mental-health pages handle sensitive data; always include it.

## 4. Build the page

Start from `templates/page.html` (the "booking first" layout: side panel plus a booker that
writes the WhatsApp message):

1. Replace every `{{TOKEN}}`. Delete OPTIONAL sections the answers do not support; do not
   pad the page with generic sections.
2. Pick the palette the client chose (azul, verde, cálido) or the one closest to their brand.
3. Main action: for a WhatsApp or booking goal, the WhatsApp button. For "que me llamen",
   the call button (`btn-call`, `js-tel`) first and WhatsApp second, in the side panel and the
   phone bar (see the comments in the template). Ask in the interview whether they also
   want WhatsApp, and recommend it.
4. Booker: 2-3 fieldsets drawn from the answers (reason or service, place or modality,
   time of day using their real hours). The message template must read naturally with
   every combination.
5. Write copy for **this audience's worries** (from block 3), plainly, in the client's
   language. Short sentences, no clichés, no promises of results.
6. Everything not supplied stays visible with `class="ph"` ("Por aprobar"). The page shows
   a draft banner while any remain; that is intended.
7. Photos the client sent go in `images/` next to the page (resize to at most 1600 px wide)
   and replace the placeholders. If you can deliver only one file, embed them as
   compressed data URIs instead.
8. Type-specific rules:
   - Mental health: no patient testimonials. If they do not attend suicide risk, include the
     national crisis line in a notice, after the client agrees (Mexico: Línea de la Vida
     800 911 2000; look up and confirm the current number for other countries).
   - Fixed premises: publish the neighbourhood only, unless the client wants the full
     address.
   - Price worries with no published price: "Pregúntame por costos y opciones por WhatsApp"
     (for calls: "Te doy precio por teléfono, sin compromiso").
   - Emergency services: lead with the response time and hours ("Llego en 1 hora",
     "Urgencias 24 h"), and add a "what do I do meanwhile" FAQ (e.g. close the water valve).
9. Check it: open it in a browser if you can (desktop and phone width), click each chip and
   confirm the message and the `https://wa.me/<country><number>?text=` link are right.

## 5. Review and publish

- Send the page (or a preview link) and ask for "aprobado" or a list of changes. **Two
  rounds of changes** are included; after that, say further changes are a new request.
- **Publish only when** no `ph` element remains and the client said "aprobado". Never
  publish a page with the draft banner.
- Default host: Vercel, if the user has it connected; otherwise give the files and short
  instructions for their host. Until they buy a domain, a free address is fine.
- **Vercel previews:** a new project's first deployment is *production*, and its short
  address (`<project>.vercel.app`) is public, whatever target you ask for. So create the
  project first with Vercel Authentication on everything (`ssoProtection.deploymentType:
  "all"`), then deploy, then check the short address answers with a redirect to Vercel's
  login before sharing anything. Share links for review expire in about a day; test one in
  a fresh browser before sending it to the client.

## Files (Claude Code)

```
clients/<slug>/
  answers.md                # answers per block, skipped items, review rounds, lessons
  index.html                # the page
  logos.html                # only if logos were proposed
  aviso-de-privacidad.html  # only if drafted
  images/                   # client photos and logo
```

Use an anonymous slug (`client-01`, `client-02`...) unless the user says otherwise.
In claude.ai, deliver `index.html` (and the others) as downloadable files.
