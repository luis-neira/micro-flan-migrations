#!/usr/bin/env bash
set -e  # Exit on first error

# Check if PostgreSQL is running
if ! pg_isready -h localhost -p 5432 -U postgres > /dev/null 2>&1; then
  echo "Error: PostgreSQL server is not running. Please start it and try again."
  exit 1
fi

echo "Creating user 'dbowner'..."
createuser -h localhost -p 5432 -U postgres --pwprompt dbowner

echo "Creating database 'myapp'..."
createdb myapp -h localhost -p 5432 -U postgres --owner=dbowner

echo "Creating database 'myapp_shadow'..."
createdb myapp_shadow -h localhost -p 5432 -U postgres --owner=dbowner

echo "Done!"
