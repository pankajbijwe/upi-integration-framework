@echo off

cd services\auth-service
call mvn clean package -DskipTests

cd ..\merchant-service
call mvn clean package -DskipTests

cd ..\payment-service
call mvn clean package -DskipTests

cd ..\qr-service
call mvn clean package -DskipTests

cd ..\..

docker compose build
docker compose up -d

pause
