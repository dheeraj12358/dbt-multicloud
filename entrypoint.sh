#!/bin/bash
set -e

# Wait for Postgres to be ready
echo "Waiting for Postgres at airflow-docker-postgres-1:5432..."
while ! nc -z airflow-docker-postgres-1 5432; do
  echo "Postgres not ready, sleeping 3s..."
  sleep 3
done

# Wait for Airflow API to be healthy
echo "Waiting for Airflow API at airflow-docker-airflow-apiserver-1:8080..."
while ! curl --silent --fail http://airflow-docker-airflow-apiserver-1:8080/api/v2/monitor/health; do
  echo "Airflow API not ready, sleeping 5s..."
  sleep 5
done

echo "Services are up!"

# Pull latest code
if [ -d "/usr/app/dbt/.git" ]; then
  echo "Pulling latest code from Git..."
  git pull || true
fi

# Run dbt command passed to container, default to sleep infinity
if [ $# -gt 0 ]; then
  echo "Running command: $@"
  exec "$@"
else
  echo "No command provided, keeping container alive..."
  exec sleep infinity
fi