#!/bin/bash

echo "🚀 Starting Wonderful React App..."

# Function to check if a service is running
check_service() {
    local service_name=$1
    local port=$2
    local max_attempts=30
    local attempt=1

    echo "⏳ Waiting for $service_name to start on port $port..."
    
    while [ $attempt -le $max_attempts ]; do
        if curl -f -s "http://localhost:$port/health" > /dev/null 2>&1 || \
           curl -f -s "http://localhost:$port" > /dev/null 2>&1; then
            echo "✅ $service_name is running on port $port"
            return 0
        fi
        
        echo "   Attempt $attempt/$max_attempts - waiting for $service_name..."
        sleep 2
        attempt=$((attempt + 1))
    done
    
    echo "❌ $service_name failed to start on port $port"
    return 1
}

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is available
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    echo "❌ Docker Compose is not available. Please install Docker Compose."
    exit 1
fi

# Use docker-compose or docker compose based on what's available
if command -v docker-compose &> /dev/null; then
    DOCKER_COMPOSE_CMD="docker-compose"
else
    DOCKER_COMPOSE_CMD="docker compose"
fi

echo "🐳 Starting services with Docker Compose..."

# Check if database is set up
echo "🔍 Checking external database setup..."
if ! mysql -h"192.168.4.74" -u"cv_ml" -p"pPAFNeIZhaccpCca" -e "SHOW TABLES LIKE 'wonderful_app_users';" cv3_ml 2>/dev/null | grep -q "wonderful_app_users"; then
    echo "📊 Setting up database tables..."
    cd database
    ./setup_external.sh
    if [ $? -ne 0 ]; then
        echo "❌ Database setup failed. Please run the setup manually:"
        echo "   cd database && ./setup_external.sh"
        exit 1
    fi
    cd ..
else
    echo "✅ Database tables already exist"
fi

# Start the services
$DOCKER_COMPOSE_CMD up -d --build

if [ $? -ne 0 ]; then
    echo "❌ Failed to start services with Docker Compose"
    exit 1
fi

# Check each service
echo ""
echo "🔍 Checking service health..."

# Check if external MySQL is accessible
echo "⏳ Checking external MySQL database connection..."
if ! mysql -h"192.168.4.74" -u"cv_ml" -p"pPAFNeIZhaccpCca" -e "SELECT 1;" cv3_ml >/dev/null 2>&1; then
    echo "❌ Cannot connect to external MySQL database"
    echo "Please check database credentials and network connectivity"
    exit 1
else
    echo "✅ External MySQL database is accessible"
fi

# Check Backend
if ! check_service "Backend API" "8000"; then
    echo "❌ Backend service check failed. Checking logs..."
    $DOCKER_COMPOSE_CMD logs backend
    exit 1
fi

# Check Frontend
if ! check_service "Frontend" "3000"; then
    echo "❌ Frontend service check failed. Checking logs..."
    $DOCKER_COMPOSE_CMD logs frontend
    exit 1
fi

echo ""
echo "🎉 All services are running successfully!"
echo ""
echo "📝 Application URLs:"
echo "   Frontend:          http://localhost:3000"
echo "   Backend API:       http://localhost:8000"
echo "   API Documentation: http://localhost:8000/docs"
echo ""
echo "�️  External Database:"
echo "   Host: 192.168.4.74"
echo "   Database: cv3_ml"
echo "   Tables: wonderful_app_*"
echo ""
echo "�👤 Sample Login Credentials:"
echo "   Admin:     admin / admin123"
echo "   Demo User: demo_user / user123"
echo ""
echo "🛠️  Useful Commands:"
echo "   View logs:    $DOCKER_COMPOSE_CMD logs -f [service_name]"
echo "   Stop services: $DOCKER_COMPOSE_CMD down"
echo "   Restart:      $DOCKER_COMPOSE_CMD restart [service_name]"
echo ""
echo "Happy coding! 🚀"