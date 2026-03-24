#!/bin/bash
set -e

# Create multiple databases if they don't exist
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
    SELECT 'CREATE DATABASE "$USERS_DB"'
    WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = '$USERS_DB')\gexec
    
    SELECT 'CREATE DATABASE "$CONTRACT_DB"'
    WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = '$CONTRACT_DB')\gexec
    
    SELECT 'CREATE DATABASE "$API_DB"'
    WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = '$API_DB')\gexec
EOSQL

echo "Databases created successfully!"