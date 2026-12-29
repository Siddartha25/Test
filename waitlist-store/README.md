# Waitlist store (pre-launch demand test)

Run: `ADMIN_KEY=yourSecret npm start` then open http://localhost:3000 and http://localhost:3000/admin?key=yourSecret

Storage: local JSONL in `data/` by default. For production set `SUPABASE_URL` and `SUPABASE_SERVICE_KEY` (run `schema.sql` in Supabase first).

Edit `public/config.js` for product, price variants, images/video and `metaPixelId`.
Ad URL format: `https://yoursite.com/?utm_source=meta&utm_campaign=lamp1&utm_content=video1`
Force a price variant with `&price=1799`.

## Free deployment (Vercel + MongoDB Atlas M0)
1. Create a free MongoDB Atlas M0 cluster, a DB user, and allow network access `0.0.0.0/0`. Copy the connection string.
2. Push this folder to GitHub, import it in Vercel (free Hobby plan).
3. Set env vars in Vercel: `MONGODB_URI`, `ADMIN_KEY` (and optionally `MONGODB_DB`).
4. Deploy. Dashboard: `https://your-site.vercel.app/admin?key=YOUR_ADMIN_KEY`.
Events go to the `events` collection, leads to `leads`.
