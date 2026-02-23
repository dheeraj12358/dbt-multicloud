docker network ls
docker network inspect airflow-docker_default

docker-compose build
docker-compose up -d dbt

docker-compose down
docker-compose up -d --build dbt

docker compose down
docker compose up -d
docker exec -it dbt bash
cd /usr/app/dbt
ls
 docker compose run --rm dbt dbt init .
docker exec -it dbt bash
echo $SNOWFLAKE_ACCOUNT
dbt debug --profiles-dir .

nc -zv airflow-docker-postgres-1 5432
openssl s_client -connect ohzbkya-xvc55143.us-west-2.snowflakecomputing.com:443

docker run --rm -it -v D:/CONTAINER/dbt-docker:/root/.dbt dbt-docker-dbt:latest bash

SNOWFLAKE_PASSWORD=Dheerjjun@2026