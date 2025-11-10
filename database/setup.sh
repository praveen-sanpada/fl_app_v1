#!/bin/bash

# Database configuration
DB_HOST="localhost"
DB_PORT="3306"
DB_USER="root"
DB_PASSWORD="password"
DB_NAME="wonderful_app"

echo "🚀 Setting up MySQL database for Wonderful App..."

# Check if MySQL is running
if ! mysqladmin ping -h"$DB_HOST" -P"$DB_PORT" -u"$DB_USER" -p"$DB_PASSWORD" --silent; then
    echo "❌ Error: MySQL server is not running or connection failed"
    echo "Please ensure MySQL is installed and running"
    exit 1
fi

echo "✅ MySQL connection successful"

# Create database and tables
echo "📊 Creating database and tables..."
mysql -h"$DB_HOST" -P"$DB_PORT" -u"$DB_USER" -p"$DB_PASSWORD" < init.sql

if [ $? -eq 0 ]; then
    echo "✅ Database setup completed successfully!"
    echo ""
    echo "📝 Database Details:"
    echo "   Host: $DB_HOST"
    echo "   Port: $DB_PORT"
    echo "   Database: $DB_NAME"
    echo "   Username: $DB_USER"
    echo ""
    echo "👤 Sample Users Created:"
    echo "   Admin: admin / admin123"
    echo "   Demo User: demo_user / user123"
    echo ""
    echo "🎉 You can now start the backend server!"
else
    echo "❌ Error: Database setup failed"
    exit 1
fi