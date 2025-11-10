#!/bin/bash

# External Database configuration
DB_HOST="192.168.4.74"
DB_PORT="3306"
DB_USER="cv_ml"
DB_PASSWORD="pPAFNeIZhaccpCca"
DB_NAME="cv3_ml"

echo "🚀 Setting up Wonderful App tables in external MySQL database..."

# Check if MySQL client is installed
if ! command -v mysql &> /dev/null; then
    echo "❌ Error: MySQL client is not installed"
    echo "Please install MySQL client:"
    echo "  Ubuntu/Debian: sudo apt install mysql-client"
    echo "  CentOS/RHEL: sudo yum install mysql"
    echo "  macOS: brew install mysql-client"
    exit 1
fi

# Test database connection
echo "🔍 Testing database connection..."
if ! mysql -h"$DB_HOST" -P"$DB_PORT" -u"$DB_USER" -p"$DB_PASSWORD" -e "SELECT 1;" "$DB_NAME" >/dev/null 2>&1; then
    echo "❌ Error: Cannot connect to MySQL database"
    echo "Please check the following:"
    echo "   Host: $DB_HOST"
    echo "   Port: $DB_PORT"
    echo "   Database: $DB_NAME"
    echo "   Username: $DB_USER"
    echo "   Password: [HIDDEN]"
    echo ""
    echo "Make sure:"
    echo "   1. The database server is running"
    echo "   2. The credentials are correct"
    echo "   3. The database '$DB_NAME' exists"
    echo "   4. The user '$DB_USER' has permissions"
    echo "   5. Firewall allows connection to port $DB_PORT"
    exit 1
fi

echo "✅ Database connection successful"

# Create tables
echo "📊 Creating Wonderful App tables..."
mysql -h"$DB_HOST" -P"$DB_PORT" -u"$DB_USER" -p"$DB_PASSWORD" "$DB_NAME" < init_external.sql

if [ $? -eq 0 ]; then
    echo "✅ Database tables created successfully!"
    echo ""
    echo "📝 Database Details:"
    echo "   Host: $DB_HOST"
    echo "   Port: $DB_PORT"
    echo "   Database: $DB_NAME"
    echo "   Username: $DB_USER"
    echo ""
    echo "🏷️  Table Prefix: wonderful_app_"
    echo "   Tables created:"
    echo "   - wonderful_app_users"
    echo "   - wonderful_app_posts"  
    echo "   - wonderful_app_comments"
    echo "   - wonderful_app_categories"
    echo ""
    echo "👤 Sample Users Created:"
    echo "   Admin: admin / admin123"
    echo "   Demo User: demo_user / user123"
    echo ""
    echo "🎉 You can now start the backend server!"
    echo ""
    echo "🚀 To start the application:"
    echo "   cd /home/praveen/Desktop/Vinfotech/Praveen/T_APP/FL"
    echo "   docker-compose up --build"
else
    echo "❌ Error: Database setup failed"
    exit 1
fi