#!/usr/bin/env bash
set -e  # Exit on first error

export PGPASSWORD=$POSTGRES_PASSWORD

# Wait until Postgres is ready
echo "Waiting for PostgreSQL to be ready..."
until pg_isready -h db -p 5432 -U postgres > /dev/null 2>&1; do
  echo "Still waiting..."
  sleep 2
done
echo "PostgreSQL is ready!"

echo "Creating user 'dbowner'..."
createuser -h db -p 5432 -U postgres dbowner

echo "Setting password for 'dbowner'..."
psql -h db -p 5432 -U postgres -d postgres -c "ALTER USER dbowner WITH PASSWORD 'password';"

echo "Creating database 'myapp'..."
createdb -h db -p 5432 -U postgres --owner=dbowner myapp

echo "Creating database 'myapp_shadow'..."
createdb -h db -p 5432 -U postgres --owner=dbowner myapp_shadow

echo "Done!"
