#!/bin/bash
set -e

rm -f tmp/pids/server.pid

if [ "$RAILS_ENV" = "development" ]; then
  echo "Running db:prepare..."
  bin/rails db:prepare

  echo "Running asset:precompile..."
  bin/rails assets:precompile
fi

TABLE_COUNT=$(bin/rails runner "puts ActiveRecord::Base.connection.tables.count")
if [ "$TABLE_COUNT" -eq 0 ]; then
  echo "No tables found... running db:seed for first initialization..."
  bin/rails db:seed
else
  echo "Database already initialized... skipping db:seed."
fi


exec "$@"