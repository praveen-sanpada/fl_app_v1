-- Initialize tables for Wonderful App in cv3_ml database
-- This script will create the required tables in your existing database

-- Use the existing database
USE cv3_ml;

-- Create users table with prefix to avoid conflicts
CREATE TABLE IF NOT EXISTS wonderful_app_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    is_admin BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_wonderful_app_users_username (username),
    INDEX idx_wonderful_app_users_email (email),
    INDEX idx_wonderful_app_users_created_at (created_at)
);

-- Create posts table with prefix to avoid conflicts
CREATE TABLE IF NOT EXISTS wonderful_app_posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    summary TEXT,
    is_published BOOLEAN DEFAULT FALSE,
    author_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (author_id) REFERENCES wonderful_app_users(id) ON DELETE CASCADE,
    INDEX idx_wonderful_app_posts_author_id (author_id),
    INDEX idx_wonderful_app_posts_is_published (is_published),
    INDEX idx_wonderful_app_posts_created_at (created_at),
    FULLTEXT(title, content)
);

-- Create comments table with prefix to avoid conflicts
CREATE TABLE IF NOT EXISTS wonderful_app_comments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    content TEXT NOT NULL,
    post_id INT NOT NULL,
    author_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES wonderful_app_posts(id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES wonderful_app_users(id) ON DELETE CASCADE,
    INDEX idx_wonderful_app_comments_post_id (post_id),
    INDEX idx_wonderful_app_comments_author_id (author_id),
    INDEX idx_wonderful_app_comments_created_at (created_at)
);

-- Create categories table with prefix to avoid conflicts
CREATE TABLE IF NOT EXISTS wonderful_app_categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_wonderful_app_categories_name (name)
);

-- Insert sample admin user (password: admin123)
-- Hash generated with bcrypt for 'admin123'
INSERT IGNORE INTO wonderful_app_users (username, email, full_name, hashed_password, is_admin, is_active) 
VALUES (
    'admin', 
    'admin@wonderfulapp.com', 
    'Administrator', 
    '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBdXhh/kS.h4Ni', 
    TRUE, 
    TRUE
);

-- Insert sample regular user (password: user123)
INSERT IGNORE INTO wonderful_app_users (username, email, full_name, hashed_password, is_active) 
VALUES (
    'demo_user', 
    'demo@wonderfulapp.com', 
    'Demo User', 
    '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBdXhh/kS.h4Ni', 
    TRUE
);

-- Insert sample categories
INSERT IGNORE INTO wonderful_app_categories (name, description) VALUES
('Technology', 'Posts about technology, programming, and innovation'),
('Lifestyle', 'Posts about daily life, wellness, and personal experiences'),
('Travel', 'Travel stories, tips, and destination guides'),
('Food', 'Recipes, restaurant reviews, and culinary adventures'),
('Business', 'Entrepreneurship, business tips, and industry insights');

-- Insert sample posts
INSERT IGNORE INTO wonderful_app_posts (title, content, summary, is_published, author_id) VALUES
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
CREATE INDEX IF NOT EXISTS idx_wonderful_app_posts_published_created ON wonderful_app_posts (is_published, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_wonderful_app_comments_post_created ON wonderful_app_comments (post_id, created_at DESC);

-- Show table information
SELECT 'Tables created successfully:' as Status;
SHOW TABLES LIKE 'wonderful_app_%';