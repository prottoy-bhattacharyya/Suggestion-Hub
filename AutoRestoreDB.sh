#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONTAINER_NAME="sh_db"
MYSQL_DATABASE="suggestion_hub"
MYSQL_ROOT_PASSWORD="${MYSQL_ROOT_PASSWORD:-1234}"

cd "$SCRIPT_DIR"

read -r -p "Restore the database from backup.sql? (y/N): " choice
case "${choice,,}" in
    y|yes)
        ;;
    *)
        echo "Database restoration canceled."
        exit 0
        ;;
esac

if [[ ! -f "backup.sql" ]]; then
    echo "ERROR: backup.sql was not found in $SCRIPT_DIR" >&2
    exit 1
fi

if ! command -v docker >/dev/null 2>&1; then
    echo "ERROR: Docker is not installed or not available in PATH." >&2
    exit 1
fi

if ! docker info >/dev/null 2>&1; then
    echo "ERROR: Docker daemon is not running or you lack permission to use it." >&2
    exit 1
fi

if [[ "$(docker inspect -f '{{.State.Running}}' "$CONTAINER_NAME" 2>/dev/null || true)" != "true" ]]; then
    echo "ERROR: Docker container \"$CONTAINER_NAME\" is not running." >&2
    echo "Start it with: docker compose up -d db"
    exit 1
fi

echo "Resetting MySQL binary log and GTID state..."
docker exec "$CONTAINER_NAME" \
    mysql -uroot "-p${MYSQL_ROOT_PASSWORD}" \
    -e "RESET BINARY LOGS AND GTIDS;"

echo "Restoring database from backup.sql..."
docker exec -i "$CONTAINER_NAME" \
    mysql -uroot "-p${MYSQL_ROOT_PASSWORD}" \
    --default-character-set=utf8mb4 "$MYSQL_DATABASE" < "$SCRIPT_DIR/backup.sql"

echo "Database restoration completed."
