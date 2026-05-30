#!/bin/bash
set -e

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
    CREATE USER muttlogbook WITH PASSWORD '$POSTGRES_PASSWORD';
    CREATE DATABASE muttlogbook OWNER muttlogbook;

    CREATE USER muttsniffer WITH PASSWORD '$POSTGRES_PASSWORD';
    CREATE DATABASE muttsniffer OWNER muttsniffer;

    CREATE USER muttbooks WITH PASSWORD '$POSTGRES_PASSWORD';
    CREATE DATABASE muttbooks OWNER muttbooks;

    CREATE USER muttnotes WITH PASSWORD '$POSTGRES_PASSWORD';
    CREATE DATABASE muttnotes OWNER muttnotes;

    CREATE USER muttagent WITH PASSWORD '$POSTGRES_PASSWORD';
    CREATE DATABASE muttagent OWNER muttagent;

    CREATE USER muttcues WITH PASSWORD '$POSTGRES_PASSWORD';
    CREATE DATABASE muttcues OWNER muttcues;
EOSQL
