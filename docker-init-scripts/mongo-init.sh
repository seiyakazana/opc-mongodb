#!/bin/bash
set -e

echo "[docker-init] Creating MongoDB users from environment variables..."

# Ensure required variables are set
: "${MONGO_INITDB_DATABASE:?MONGO_INITDB_DATABASE must be set}"
: "${DB_ADMIN_USER:?DB_ADMIN_USER must be set}"
: "${DB_ADMIN_PWD:?DB_ADMIN_PWD must be set}"
: "${APP_USER:?APP_USER must be set}"
: "${APP_PWD:?APP_PWD must be set}"

mongosh <<EOF
db = db.getSiblingDB('${MONGO_INITDB_DATABASE}');

db.createUser({
  user: '${DB_ADMIN_USER}',
  pwd: '${DB_ADMIN_PWD}',
  roles: [ { role: 'dbOwner', db: '${MONGO_INITDB_DATABASE}' } ]
});

db.createUser({
  user: '${APP_USER}',
  pwd: '${APP_PWD}',
  roles: [ { role: 'readWrite', db: '${MONGO_INITDB_DATABASE}' } ]
});
EOF

echo "[docker-init] Users created successfully."
