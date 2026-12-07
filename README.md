# Sneh Melava 2026 – Get Together

Mobile web app for the reunion of **Shrimati Narmadabai Agrawal Vidyalaya, Dongarkinhi — Class 10, 1999–2000**.

- **Event:** 12 December 2026, 10 am – 5 pm, at the school, Dongarkinhi. Includes the programme, organiser contact, Google Maps link and countdown.
- **Classmates:** cards with photo, name, occupation, current address, map location (Google Maps link or lat/long), WhatsApp number and a school memory.
- **Photos:** a shared gallery of function photos.

## Files
- `index.html` — the whole app (HTML, CSS and JS in one file)
- `poster.jpg` — the invitation poster

## Note on shared data
Classmate cards and photos are saved through the Claude artifact runtime (`claude.use("db")` and `claude.use("assets")`).
They work in the hosted Claude artifact. Opened directly from this repo or GitHub Pages, the page shows the event details and poster only.
