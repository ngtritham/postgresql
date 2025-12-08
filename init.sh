#!/bin/bash

# Start PostgreSQL with Docker Compose
docker compose up -d

# Load creds from env 
direnv allow . 

echo "PostgreSQL environment initialized"
echo "Connection details:"
echo "  PGHOST=$PGHOST"
echo "  PGPORT=$PGPORT"
echo "  PGUSER=$PGUSER"
echo "  PGDATABASE=$PGDATABASE"
