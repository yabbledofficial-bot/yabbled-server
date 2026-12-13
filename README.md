# Yabbled public server
One server on the internet that every Yabbled app connects to. It also works as a website: open its address in any browser.

## Deploy on Render (simplest)
1. Put this folder in a GitHub repo. On render.com choose New > Blueprint and pick the repo (it reads render.yaml).
2. The plan is "starter" (paid, about $7/month) because it includes a permanent disk. That disk is what keeps accounts and messages.
   The free plan has NO permanent disk, so accounts are wiped on every restart. Do not use free for a real server.
3. When it finishes, copy the address (like https://yabbled.onrender.com) and give it to the Yabbled app.

## Other hosts
Any host that runs Docker or Node 22 with a persistent folder works (Fly.io, a VPS, Railway). Mount a volume at /data.
Environment: JWT_SECRET (long random text), DB_PATH=/data/yabbled.db, PORT (set by the host).
