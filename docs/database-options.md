# Sneh Melava – Database options

## Comparison

| Point | Supabase (recommended) | MongoDB |
|---|---|---|
| Extra server needed | No – the page talks to it directly | Yes – a small server on Render or similar |
| Photo storage | Included (1 GB free) | Needs Cloudinary or GridFS as well |
| Setup for you | About 5 minutes | About 20 minutes, across 3 services |
| Cost | Free | Free |

## Supabase setup

- [ ] 1. Sign up at supabase.com and create a new project (any name; region e.g. Mumbai)
- [ ] 2. Open Project Settings → API
- [ ] 3. Copy the Project URL and send it to Claude
- [ ] 4. Copy the anon public key and send it to Claude (safe to share – it is made for web pages)
- [ ] 5. Claude connects the GitHub app and pushes the code
- [ ] 6. Classmates open the GitHub link and log in with the class login to add their card, profile photo and gallery photos
