#!/bin/bash
cd "$(dirname "$0")/.."

echo "========================================"
echo "   Green Groves - Docker Setup"
echo "========================================"
echo ""

echo "[1/3] Starting Docker containers..."
docker-compose up -d

echo ""
echo "[2/3] Waiting for services to be ready..."
sleep 10

echo ""
echo "[3/3] Opening browser..."
open http://localhost:3000

echo ""
echo "========================================"
echo "   Setup Complete!"
echo "========================================"
echo ""
echo "Frontend:      http://localhost:3000"
echo "Backend API:   http://localhost:8000/api"
echo "phpMyAdmin:    http://localhost:8084"
echo ""
echo "To view logs:  docker-compose logs -f"
echo "To stop:       docker-compose stop"
echo ""
echo ""
echo "Press any key to close this window..."
read -n 1 -s

