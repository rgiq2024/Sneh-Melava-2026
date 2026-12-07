# Sneh Melava 2026 – Get Together

Mobile web app for the reunion of **Shrimati Narmadabai Agrawal Vidyalaya, Dongarkinhi — Class 10, 1999–2000**.

- **Event:** 20 December 2026, 10 am – 5 pm, at the school, Dongarkinhi ([map](https://www.google.com/maps/search/?api=1&query=20.207430934152388%2C76.8983052480534)). Includes the programme, organiser contact, Google Maps link and countdown.
- **Classmates:** cards with photo, name, occupation, current address, map location (Google Maps link or lat/long), WhatsApp number and a school memory.
- **Photos:** a shared gallery of function photos.

## Files
- `index.html` — the whole app (HTML, CSS and JS in one file)
- `poster.jpg` — the invitation poster

## Shared data
- In the Claude artifact, cards and photos are saved through Claude's own storage.
- On GitHub Pages, they are saved in Supabase (table `app_docs`, storage bucket `photos`). Run `docs/supabase-setup.sql` once in the Supabase SQL Editor, then add the login keys.
- The Supabase key in `index.html` is the *publishable* key, which is meant to be public. Access to the data is checked by the database using the class login.

## Access
The app opens behind a login screen (one shared class Login ID and password, set by the organiser in *Edit event details*).
This is a convenience lock, not strong security: the real access control is who the Claude link is shared with.
