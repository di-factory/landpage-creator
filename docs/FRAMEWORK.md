# Interview framework

The interview the agent will run with each client. Grilling style: rounds of numbered
questions, each with a suggested answer, so a client can reply "yes".

## Blocks, in order

1. **Business**: name, what they do, where, since when
2. **Goal**: the one action a visitor should take (WhatsApp, call, booking, form, purchase)
3. **Audience**: who the customer is and what they worry about
4. **Offer**: services or products, prices if public, what makes them different
5. **Trust**: testimonials, numbers, certifications, logos of known customers
6. **Look**: logo, colours, fonts, photos (uploaded), sites they like
7. **Contact and legal**: phone, address, opening hours, social links, privacy notice
8. **Language and domain**: page language, whether they own a domain

## Rules

- Blocks 1, 2 and 7 are mandatory; the client may skip at most 3 of the others (3, 4, 5, 6, 8).
- At most 12 questions in the whole interview, 8 ideally: one per block. A follow-up spends
  from the same budget.
- Two messages: blocks 1-4, then blocks 5-8. The second waits for the answers to the first.
- Start in Spanish; switch to English whenever the client asks.
- The interviewer knows nothing about the client beforehand: suggestions are examples of
  the shape of an answer, not guesses about the business.
- Whatever is missing gets placeholder text or stock photos, marked for the client to approve.
- Nothing goes to production until the client approves the finished page.

## The eight questions

The current wording, in Spanish, is in `clients/client-01/message-1.md` and `message-2.md`.
Each question names its block, asks for everything the block needs in one go, and shows an
example answer or a recommended default.
