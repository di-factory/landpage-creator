# Interview framework

The interview run with each client. Grilling style: short rounds, each question
with an example or a recommended default, so the client can reply "sí".

## Blocks

1. **Business**: what they do, where, since when
2. **Goal**: the one action a visitor should take (WhatsApp, call, booking, form, purchase)
3. **Audience**: who the customer is and what they worry about
4. **Offer**: services or products, prices if public, what makes them different
5. **Trust**: testimonials, numbers, credentials
6. **Look**: logo, colours, photos (uploaded), sites they like
7. **Contact and legal**: phone, address, hours, social links, privacy notice
8. **Language and domain**: page language, whether they own a domain

## Business types

Decided from the first answer, confirmed in the second message.

| Type | Examples | Its questions focus on |
|---|---|---|
| Health and wellbeing | doctor, psychologist, dentist, nutritionist | credentials and licence, specialities, booking, privacy, a calm tone |
| Home and field services | plumber, electrician, cleaning, repair | service area, urgency and response time, price ranges, call now |
| Professional services | lawyer, accountant, consultant, architect | experience, cases, credentials, a first consultation |
| Shops and food | shop, restaurant, bakery, products | products and photos, location, hours, ordering |
| Other | anything else | the general questions |

## Flow

| Message | Questions | Blocks |
|---|---|---|
| 0 | Welcome: how long it takes, what to gather, "paso", preview and 2 change rounds, English on request | none |
| 1 | Your name, what you do and where? What should a visitor do? | 1, 2 |
| 2 | Confirm the type; for bookings, how they book; the type's offer and audience questions | 1, 2, 3, 4 |
| 3 | The type's trust question; look and photos | 5, 6 |
| 4 | Contact and legal; language and domain | 7, 8 |
| 5 | Only if needed: what is still missing from answered questions | any |

The wording for each type, in Spanish, is in `questions.es.md` (next to this file).

## Rules

- Blocks 1, 2 and 7 are mandatory; the client may skip at most 3 of the others ("paso").
- About 9 questions; 12 is a soft cap (two or three over is fine). Follow-ups count.
- Each message has 2-3 questions and waits for the answers to the one before.
- Start in Spanish; switch to English whenever the client asks.
- The interviewer knows nothing about the client beforehand: examples show the shape of an
  answer, not guesses about the business.
- Whatever is missing gets placeholder text or stock photos, marked for the client to approve.
- Nothing goes to production until the client approves the finished page.
