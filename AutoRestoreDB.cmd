@echo off
setlocal EnableExtensions

cd /d "%~dp0"

choice /C YN /N /M "Restore the database from backup.sql? (Y/N): "
if errorlevel 2 goto canceled

if not exist "backup.sql" (
    echo ERROR: backup.sql was not found in "%~dp0".
    goto failed
)

docker version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Docker is not running or is not available in PATH.
    goto failed
)

docker inspect -f "{{.State.Running}}" sh_db >nul 2>&1
if errorlevel 1 (
    echo ERROR: Docker container "sh_db" is not running.
    echo Start it with: docker compose up -d db
    goto failed
)

echo Resetting MySQL binary log and GTID state...
docker exec sh_db mysql -uroot -p1234 -e "RESET BINARY LOGS AND GTIDS;"
if errorlevel 1 (
    echo ERROR: Could not reset the MySQL binary log and GTID state.
    goto failed
)

echo Restoring database from backup.sql...
docker exec -i sh_db mysql -uroot -p1234 --default-character-set=utf8mb4 suggestion_hub < "backup.sql"
if errorlevel 1 (
    echo ERROR: Database restoration failed.
    goto failed
)

echo Database restoration completed.
goto end

:canceled
echo Database restoration canceled.
goto end

:failed
endlocal
exit /b 1

:end
endlocal
