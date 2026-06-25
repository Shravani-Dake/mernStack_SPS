create database mern_project;

use mern_project;

-- 1. Users Table (Stores both Admins and Students)
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(100),
    mobile VARCHAR(15),
    role VARCHAR(10) DEFAULT 'student', -- This is the KEY column for your logic
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Courses Table (Admin creates these)
CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2),
    start_date DATE,
    end_date DATE,
    image_url VARCHAR(255), -- To store the course thumbnail
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Videos Table (Linked to Courses)
CREATE TABLE videos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT, -- Foreign Key linking to courses table
    title VARCHAR(100),
    url VARCHAR(255), -- YouTube link
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

-- 4. Enrollments Table (Links Students to Courses)
CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    course_id INT,
    enrolled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

select * from users;

select * from courses;

UPDATE users SET role = 'admin' WHERE email = 'shravanidake17@gmail.com';

ALTER TABLE courses MODIFY image_url VARCHAR(500);

ALTER TABLE courses ADD COLUMN expire_days INT DEFAULT 31;

select * from users;

INSERT INTO users (name, email, password, mobile, role)
VALUES (
  'Admin User',
  'admin17@gmail.com',
  'admin123',     -- later hash this in backend
  '9999999999',
  'admin'
);



