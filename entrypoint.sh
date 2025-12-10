#!/bin/bash
set -e

rm -f tmp/pids/server.pid

if [ -n "$POSTGRES_HOST" ]; then
  echo "Waiting for PostgreSQL to be ready..."
  until pg_isready -h "$POSTGRES_HOST" -p "${POSTGRES_PORT:-5432}" -U "$POSTGRES_USER"; do
    sleep 1
  done
  echo "PostgreSQL is ready."
fi

if [ "$RAILS_ENV" = "development" ]; then
  echo "Running db:prepare..."
  bin/rails db:prepare
fi

TABLE_COUNT=$(bin/rails runner "puts ActiveRecord::Base.connection.tables.count")
if [ "$TABLE_COUNT" -eq 0 ]; then
  echo "No tables found... running db:seed for first initialization..."
  bin/rails db:seed
else
  echo "Database already initialized... skipping db:seed."
fi


exec "$@"