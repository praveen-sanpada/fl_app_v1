# 🌟 Wonderful React App

A beautiful full-stack application built with React.js, FastAPI, and MySQL. This application provides a modern blogging platform where users can create, edit, and share posts with a wonderful user experience.

## ✨ Features

### Frontend (React.js)
- 🎨 Modern, responsive UI with Material-UI
- 🔐 User authentication and authorization
- 📝 Rich post creation and editing
- 🔍 Search functionality
- 📊 User dashboard with statistics
- 🎭 Professional navigation and routing
- 📱 Mobile-responsive design
- 🌈 Beautiful animations and interactions

### Backend (FastAPI)
- ⚡ High-performance Python FastAPI framework
- 🔒 JWT-based authentication
- 📊 RESTful API with automatic documentation
- 🗄️ MySQL database integration
- 🛡️ Input validation and error handling
- 📝 Comprehensive logging
- 🔧 Environment-based configuration

### Database (External MySQL)
- 🗃️ External MySQL database on 192.168.4.74
- 🔗 Proper foreign key relationships with prefixed tables
- 📈 Performance indexes
- 🛡️ Data integrity constraints
- 🏷️ Table prefix: `wonderful_app_*` to avoid conflicts

## 🏗️ Project Structure

```
FL/
├── backend/                 # FastAPI Backend
│   ├── app/
│   │   ├── models/         # Database models
│   │   ├── routes/         # API endpoints
│   │   ├── schemas/        # Pydantic schemas
│   │   ├── services/       # Business logic
│   │   ├── database/       # Database configuration
│   │   ├── config.py       # App configuration
│   │   └── main.py         # FastAPI application
│   ├── requirements.txt    # Python dependencies
│   ├── Dockerfile         # Backend Docker configuration
│   └── .env.example       # Environment variables example
├── frontend/               # React.js Frontend
│   ├── public/            # Static files
│   ├── src/
│   │   ├── components/    # Reusable components
│   │   ├── pages/         # Page components
│   │   ├── services/      # API services
│   │   ├── context/       # React context
│   │   ├── hooks/         # Custom hooks
│   │   ├── App.js         # Main App component
│   │   └── index.js       # Entry point
│   ├── package.json       # Node.js dependencies
│   ├── Dockerfile        # Frontend Docker configuration
│   └── .env              # Environment variables
├── database/              # Database configuration
│   ├── init.sql          # Database schema and sample data
│   └── setup.sh          # Database setup script
├── nginx/                 # Nginx configuration for production
│   └── default.conf      # Nginx configuration
├── docker-compose.yml     # Development Docker Compose
├── docker-compose.prod.yml # Production Docker Compose
├── .env.example          # Environment variables example
└── README.md             # This file
```

## 🚀 Quick Start

### Prerequisites
- Node.js (v16+)
- Python (3.8+)
- MySQL (8.0+)
- Docker & Docker Compose (optional)

### Option 1: Docker Setup (Recommended)

1. **Clone the repository**
   ```bash
   cd /home/praveen/Desktop/Vinfotech/Praveen/T_APP/FL
   ```

2. **Setup external database (first time only)**
   ```bash
   cd database
   ./setup_external.sh
   ```

3. **Start the application**
   ```bash
   ./start.sh
   ```

4. **Access the application**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:8000
   - API Documentation: http://localhost:8000/docs

### Option 2: Manual Setup

#### Database Setup
1. **Setup external database (first time only)**
   ```bash
   cd database
   ./setup_external.sh
   ```

#### Backend Setup
1. **Navigate to backend directory**
   ```bash
   cd backend
   ```

2. **Create virtual environment**
   ```bash
   python -m venv venv
   source venv/bin/activate  # Linux/Mac
   # or
   venv\Scripts\activate     # Windows
   ```

3. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Configure environment**
   ```bash
   cp .env.example .env
   # Edit .env with your database credentials
   ```

5. **Start the backend server**
   ```bash
   uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
   ```

#### Frontend Setup
1. **Navigate to frontend directory**
   ```bash
   cd frontend
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Start the development server**
   ```bash
   npm start
   ```

## 🔧 Configuration

### Environment Variables

#### Backend (.env)
```env
DATABASE_URL=mysql+pymysql://cv_ml:pPAFNeIZhaccpCca@192.168.4.74:3306/cv3_ml
SECRET_KEY=your-secret-key-here-change-in-production
ACCESS_TOKEN_EXPIRE_MINUTES=30
ALGORITHM=HS256
FRONTEND_URL=http://localhost:3000
HOST=0.0.0.0
PORT=8000
DEBUG=True
```

#### Frontend (.env)
```env
REACT_APP_API_URL=http://localhost:8000
```

## 👥 Default Users

The application comes with sample users for testing:

| Username   | Password | Role  | Email                    |
|------------|----------|-------|--------------------------|
| admin      | admin123 | Admin | admin@wonderfulapp.com   |
| demo_user  | user123  | User  | demo@wonderfulapp.com    |

## 📚 API Documentation

The FastAPI backend automatically generates interactive API documentation:

- **Swagger UI**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

### Main API Endpoints

#### Authentication
- `POST /auth/register` - Register new user
- `POST /auth/login` - User login

#### Users
- `GET /users/me` - Get current user profile
- `GET /users/{user_id}` - Get user by ID
- `PUT /users/{user_id}` - Update user profile
- `DELETE /users/{user_id}` - Delete user (admin only)

#### Posts
- `GET /posts` - Get all published posts
- `GET /posts/my-posts` - Get current user's posts
- `GET /posts/{post_id}` - Get specific post
- `POST /posts` - Create new post
- `PUT /posts/{post_id}` - Update post
- `DELETE /posts/{post_id}` - Delete post

## 🧪 Testing

### Backend Testing
```bash
cd backend
python -m pytest
```

### Frontend Testing
```bash
cd frontend
npm test
```

## 🚀 Production Deployment

### Using Docker Compose (Recommended)

1. **Prepare environment**
   ```bash
   cp .env.example .env
   # Edit .env with production values
   ```

2. **Deploy with Docker Compose**
   ```bash
   docker-compose -f docker-compose.prod.yml up -d
   ```

### Manual Production Deployment

1. **Backend Production Setup**
   ```bash
   cd backend
   pip install -r requirements.txt
   uvicorn app.main:app --host 0.0.0.0 --port 8000 --workers 4
   ```

2. **Frontend Production Build**
   ```bash
   cd frontend
   npm run build
   # Serve the build folder with your web server
   ```

## 🛠️ Development Tips

### Database Migrations
```bash
# If you make model changes, you can recreate the tables:
cd database
./setup_external.sh
```

### Adding New Features
1. **Backend**: Add new models in `backend/app/models/`, create schemas in `schemas/`, and implement routes in `routes/`
2. **Frontend**: Create components in `src/components/`, pages in `src/pages/`, and services in `src/services/`

### Debugging
- **Backend**: Use FastAPI's interactive docs at `/docs` for testing API endpoints
- **Frontend**: Use React Developer Tools browser extension
- **Database**: Use MySQL Workbench or phpMyAdmin for database management

## 📦 Technologies Used

### Frontend
- React 18
- Material-UI (MUI)
- React Router DOM
- React Hook Form
- React Hot Toast
- Axios

### Backend
- FastAPI
- SQLAlchemy
- Pydantic
- JWT Authentication
- Uvicorn
- MySQL

### DevOps
- Docker & Docker Compose
- Nginx
- MySQL 8.0

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Troubleshooting

### Common Issues

1. **Database Connection Error**
   - Ensure MySQL is running
   - Check database credentials in `.env`
   - Verify database exists

2. **CORS Errors**
   - Check `FRONTEND_URL` in backend configuration
   - Ensure frontend is running on correct port

3. **Authentication Issues**
   - Check `SECRET_KEY` configuration
   - Verify JWT token expiration settings

4. **Port Conflicts**
   - Change ports in `docker-compose.yml` or environment variables
   - Check if ports 3000, 8000, or 3306 are already in use

### Getting Help

- Check the API documentation at `/docs`
- Review the application logs
- Ensure all environment variables are correctly set
- Verify all services are running

---

## 🎉 Congratulations!

You now have a wonderful full-stack application running! The application features:

- ✅ Modern React.js frontend with Material-UI
- ✅ High-performance FastAPI backend
- ✅ MySQL database with optimized schema
- ✅ JWT authentication and authorization
- ✅ Docker containerization
- ✅ Production-ready configuration

Happy coding! 🚀