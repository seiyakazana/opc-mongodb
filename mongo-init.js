// WARNING: This file previously contained hard-coded credentials.
// The repository now uses `docker-init-scripts/mongo-init.sh` and a local
// `.env` file (see `.env.template`).
//
// If you still want a JS init script you can build it from your .env values
// locally and mount it into /docker-entrypoint-initdb.d, but do NOT commit
// secrets. Keep `.env` in your local machine only.