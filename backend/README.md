# Backend API Documentation

## Overview
This is the backend API for the Wonderful React App, built with FastAPI and MySQL.

## Base URL
- Development: `http://localhost:8000`
- Production: `https://your-domain.com/api`

## Authentication
The API uses JWT (JSON Web Tokens) for authentication. Include the token in the Authorization header:

```
Authorization: Bearer <your_jwt_token>
```

## API Endpoints

### Authentication

#### Register User
```http
POST /auth/register
```

**Request Body:**
```json
{
  "username": "string",
  "email": "string",
  "full_name": "string",
  "password": "string",
  "is_active": true
}
```

**Response:**
```json
{
  "id": 1,
  "username": "string",
  "email": "string",
  "full_name": "string",
  "is_active": true,
  "is_admin": false,
  "created_at": "2024-01-01T00:00:00",
  "updated_at": "2024-01-01T00:00:00"
}
```

#### Login
```http
POST /auth/login
```

**Request Body (Form Data):**
```
username: string
password: string
```

**Response:**
```json
{
  "access_token": "string",
  "token_type": "bearer"
}
```

### Users

#### Get Current User
```http
GET /users/me
Authorization: Bearer <token>
```

**Response:**
```json
{
  "id": 1,
  "username": "string",
  "email": "string",
  "full_name": "string",
  "is_active": true,
  "is_admin": false,
  "created_at": "2024-01-01T00:00:00",
  "updated_at": "2024-01-01T00:00:00"
}
```

#### Get All Users (Admin Only)
```http
GET /users?skip=0&limit=100
Authorization: Bearer <admin_token>
```

#### Get User by ID
```http
GET /users/{user_id}
Authorization: Bearer <token>
```

#### Update User
```http
PUT /users/{user_id}
Authorization: Bearer <token>
```

**Request Body:**
```json
{
  "username": "string",
  "email": "string",
  "full_name": "string",
  "is_active": true
}
```

### Posts

#### Get All Published Posts
```http
GET /posts?skip=0&limit=100&published_only=true
```

**Response:**
```json
[
  {
    "id": 1,
    "title": "string",
    "content": "string",
    "summary": "string",
    "is_published": true,
    "author_id": 1,
    "created_at": "2024-01-01T00:00:00",
    "updated_at": "2024-01-01T00:00:00",
    "author": {
      "id": 1,
      "username": "string",
      "email": "string",
      "full_name": "string"
    }
  }
]
```

#### Get My Posts
```http
GET /posts/my-posts?skip=0&limit=100
Authorization: Bearer <token>
```

#### Get Post by ID
```http
GET /posts/{post_id}
```

#### Create Post
```http
POST /posts
Authorization: Bearer <token>
```

**Request Body:**
```json
{
  "title": "string",
  "content": "string",
  "summary": "string",
  "is_published": false
}
```

#### Update Post
```http
PUT /posts/{post_id}
Authorization: Bearer <token>
```

#### Delete Post
```http
DELETE /posts/{post_id}
Authorization: Bearer <token>
```

## Status Codes

- `200` - Success
- `201` - Created
- `204` - No Content
- `400` - Bad Request
- `401` - Unauthorized
- `403` - Forbidden
- `404` - Not Found
- `500` - Internal Server Error

## Error Response Format

```json
{
  "detail": "Error message"
}
```

## Rate Limiting
Currently no rate limiting is implemented, but it's recommended for production use.

## Examples

### Authentication Flow
```bash
# Register
curl -X POST "http://localhost:8000/auth/register" \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser",
    "email": "test@example.com",
    "full_name": "Test User",
    "password": "testpass123"
  }'

# Login
curl -X POST "http://localhost:8000/auth/login" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=testuser&password=testpass123"

# Use the returned token in subsequent requests
TOKEN="your_jwt_token_here"

# Get current user
curl -X GET "http://localhost:8000/users/me" \
  -H "Authorization: Bearer $TOKEN"
```

### Posts Management
```bash
# Create a post
curl -X POST "http://localhost:8000/posts" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "My First Post",
    "content": "This is the content of my first post.",
    "summary": "A brief summary",
    "is_published": true
  }'

# Get all posts
curl -X GET "http://localhost:8000/posts"

# Update a post
curl -X PUT "http://localhost:8000/posts/1" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Updated Post Title",
    "content": "Updated content",
    "is_published": true
  }'
```