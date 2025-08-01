#!/usr/bin/env bash
set -e  # Exit on first error

# Wait until Postgres is ready
echo "Waiting for PostgreSQL to be ready..."
until pg_isready -h localhost -p 5555 -U postgres > /dev/null 2>&1; do
  echo "Still waiting..."
  sleep 2
done
echo "PostgreSQL is ready!"
