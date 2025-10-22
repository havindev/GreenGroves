#!/bin/bash
cd "$(dirname "$0")/.."

echo "========================================"
echo "   Green Groves - Stopping Docker"
echo "========================================"
echo ""

docker-compose stop

echo ""
echo "All services stopped!"
echo "To start again: docker-compose up -d"
echo ""
read -p "Press any key to continue..."

