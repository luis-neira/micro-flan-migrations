#!/usr/bin/env bash
set -e  # Exit on first error

export PGPASSWORD=password

# Wait until Postgres is ready
echo "Waiting for PostgreSQL to be ready..."
until pg_isready -h localhost -p 5555 -U postgres > /dev/null 2>&1; do
  echo "Still waiting..."
  sleep 2
done
echo "PostgreSQL is ready!"

# echo "Creating user 'dbowner' if it doesn't exist..."
# psql -h localhost -p 5555 -U postgres -d postgres -tc "SELECT 1 FROM pg_roles WHERE rolname='dbowner'" | grep -q 1 \
#   || createuser -h localhost -p 5555 -U postgres dbowner

# echo "Setting password for 'dbowner'..."
# psql -h localhost -p 5555 -U postgres -d postgres -c "ALTER USER dbowner WITH PASSWORD 'password';"

# echo "Creating database 'myapp' if it doesn't exist..."
# psql -h localhost -p 5555 -U postgres -d postgres -tc "SELECT 1 FROM pg_database WHERE datname='myapp'" | grep -q 1 \
#   || createdb -h localhost -p 5555 -U postgres --owner=dbowner myapp

# echo "Creating database 'myapp_shadow' if it doesn't exist..."
# psql -h localhost -p 5555 -U postgres -d postgres -tc "SELECT 1 FROM pg_database WHERE datname='myapp_shadow'" | grep -q 1 \
#   || createdb -h localhost -p 5555 -U postgres --owner=postgres myapp_shadow

echo "Done!"
