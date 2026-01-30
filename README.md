# ISO 27001 Dashboard — Supabase Edition
Complete Next.js + Tailwind app, wired to Supabase. Edit & save the **Automatic Security Updates** control to the DB.
## Setup
1) Create `.env.local` from `.env.example` with your Supabase URL & anon key.
2) Ensure you've run the SQL that creates `control_status` + policies + seed row.
3) `npm install` then `npm run dev`.
4) Sign in at `/auth`, then open `/control/automatic-security-updates`.
