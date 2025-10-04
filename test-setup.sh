#!/bin/bash

echo "🚀 IT Tools Docker Setup Test Script"
echo "======================================"
echo

# Test 1: Check Docker version
echo "1️⃣ Testing Docker installation..."
if command -v docker &> /dev/null; then
    echo "✅ Docker is installed: $(docker --version)"
else
    echo "❌ Docker is not installed"
    exit 1
fi

# Test 2: Check Docker Compose
echo
echo "2️⃣ Testing Docker Compose..."
if docker compose version &> /dev/null; then
    echo "✅ Docker Compose is available: $(docker compose version)"
else
    echo "❌ Docker Compose is not available"
    exit 1
fi

# Test 3: Check if container is running
echo
echo "3️⃣ Checking IT Tools container status..."
if docker compose ps | grep -q "healthy\|running"; then
    echo "✅ IT Tools container is running"
    docker compose ps
else
    echo "⚠️  IT Tools container is not running. Starting it..."
    docker compose up -d
    echo "Waiting for container to start..."
    sleep 10
fi

# Test 4: Test HTTP response
echo
echo "4️⃣ Testing web application accessibility..."
if curl -s -o /dev/null -w "%{http_code}" http://localhost:8080 | grep -q "200"; then
    echo "✅ IT Tools is accessible at http://localhost:8080"
    echo "📱 Application is ready to use!"
else
    echo "❌ IT Tools is not accessible"
    echo "📋 Container logs:"
    docker compose logs it-tools
    exit 1
fi

echo
echo "🎉 All tests passed! IT Tools is ready to use."
echo "🌐 Open your browser and visit: http://localhost:8080"
echo
echo "📝 Useful commands:"
echo "   docker compose ps          # Check container status"
echo "   docker compose logs        # View container logs"
echo "   docker compose down        # Stop the application"
echo "   docker compose up -d       # Start the application"
echo "   docker compose restart     # Restart the application"