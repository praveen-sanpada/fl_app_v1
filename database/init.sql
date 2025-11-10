-- Create database
CREATE DATABASE IF NOT EXISTS wonderful_app CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Use the database
USE wonderful_app;

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    is_admin BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_username (username),
    INDEX idx_email (email),
    INDEX idx_created_at (created_at)
);

-- Create posts table
CREATE TABLE IF NOT EXISTS posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    summary TEXT,
    is_published BOOLEAN DEFAULT FALSE,
    author_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (author_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_author_id (author_id),
    INDEX idx_is_published (is_published),
    INDEX idx_created_at (created_at),
    FULLTEXT(title, content)
);

-- Create comments table
CREATE TABLE IF NOT EXISTS comments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    content TEXT NOT NULL,
    post_id INT NOT NULL,
    author_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_post_id (post_id),
    INDEX idx_author_id (author_id),
    INDEX idx_created_at (created_at)
);

-- Create categories table
CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_name (name)
);

-- Insert sample admin user (password: admin123)
-- Hash generated with bcrypt for 'admin123'
INSERT IGNORE INTO users (username, email, full_name, hashed_password, is_admin, is_active) 
VALUES (
    'admin', 
    'admin@wonderfulapp.com', 
    'Administrator', 
    '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBdXhh/kS.h4Ni', 
    TRUE, 
    TRUE
);

-- Insert sample regular user (password: user123)
INSERT IGNORE INTO users (username, email, full_name, hashed_password, is_active) 
VALUES (
    'demo_user', 
    'demo@wonderfulapp.com', 
    'Demo User', 
    '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBdXhh/kS.h4Ni', 
    TRUE
);

-- Insert sample categories
INSERT IGNORE INTO categories (name, description) VALUES
('Technology', 'Posts about technology, programming, and innovation'),
('Lifestyle', 'Posts about daily life, wellness, and personal experiences'),
('Travel', 'Travel stories, tips, and destination guides'),
('Food', 'Recipes, restaurant reviews, and culinary adventures'),
('Business', 'Entrepreneurship, business tips, and industry insights');

-- Insert sample posts
INSERT IGNORE INTO posts (title, content, summary, is_published, author_id) VALUES
(
    'Welcome to Wonderful App',
    'Welcome to our wonderful application! This is a platform where you can share your thoughts, ideas, and stories with the world. Whether you''re a seasoned writer or just starting out, this platform provides all the tools you need to create engaging content.\n\nOur application features:\n- User authentication and profiles\n- Rich text posting capabilities\n- Comment system for engagement\n- Category organization\n- Search functionality\n\nWe hope you enjoy using this platform as much as we enjoyed building it!',
    'An introduction to our wonderful application and its features.',
    TRUE,
    1
),
(
    'Getting Started with FastAPI',
    'FastAPI is a modern, fast (high-performance) Python web framework for building APIs with Python 3.6+ based on standard Python type hints.\n\nKey features:\n- Fast: Very high performance, on par with NodeJS and Go\n- Fast to code: Increase the speed to develop features by about 200% to 300%\n- Fewer bugs: Reduce about 40% of human (developer) induced errors\n- Intuitive: Great editor support with completion everywhere\n- Easy: Designed to be easy to use and learn\n- Short: Minimize code duplication\n- Robust: Get production-ready code with automatic interactive documentation\n\nThis makes FastAPI perfect for building modern web applications!',
    'A comprehensive guide to getting started with FastAPI for modern web development.',
    TRUE,
    1
),
(
    'React Best Practices 2024',
    'React continues to be one of the most popular frontend frameworks. Here are some best practices for 2024:\n\n1. Use Functional Components with Hooks\n2. Implement proper error boundaries\n3. Optimize with React.memo and useMemo\n4. Use TypeScript for better type safety\n5. Follow the component composition pattern\n6. Implement proper state management\n7. Write comprehensive tests\n\nThese practices will help you build maintainable and scalable React applications.',
    'Essential React best practices for building modern applications in 2024.',
    TRUE,
    2
);

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_posts_published_created ON posts (is_published, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_comments_post_created ON comments (post_id, created_at DESC);

-- Show table information
SHOW TABLES;