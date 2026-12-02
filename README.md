# Summer 2027 family trip poll

A one-page poll for the family: household Airbnb budget, blackout dates, trip type, length, travel distance and rental priorities. No sign-in for anyone. The Results tab adds up the budgets, finds the best date windows and tallies the votes live.

## Setup (one time)

1. **Supabase**: create a free project at supabase.com. Open **SQL Editor**, paste in `setup.sql` and run it.
2. Under **Project Settings → API**, copy the **Project URL** and the **anon / publishable key** into `config.js`.
3. **GitHub Pages**: repo **Settings → Pages → Build and deployment → Deploy from a branch → `main` / root → Save**.

The poll will be at `https://andersondaniel48-dot.github.io/familyform/`.

## Notes

- Each phone remembers its own household. Someone on a new phone can tap **This is us** in the Households table to edit their answers.
- Anyone with the link can read and edit answers, so share it only in the family chat.
- To remove a test or duplicate entry, delete the row in Supabase → Table Editor → `responses`.
- The summer window (June–August 2027) and the answer options are at the top of the script in `index.html`.
