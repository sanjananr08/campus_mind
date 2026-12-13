-- CampusMind database setup (MySQL 8). Safe to run more than once.
CREATE DATABASE IF NOT EXISTS campusmind_db CHARACTER SET utf8mb4;
USE campusmind_db;

CREATE TABLE IF NOT EXISTS student (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(80) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS research_entry (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  student_id BIGINT NOT NULL,
  conversation_id VARCHAR(36) NOT NULL,
  question TEXT NOT NULL,
  answer LONGTEXT NOT NULL,
  created_at DATETIME(6),
  FOREIGN KEY (student_id) REFERENCES student(id)
);

CREATE TABLE IF NOT EXISTS research_paper (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  student_id BIGINT NOT NULL,
  file_name VARCHAR(255),
  page_count INT NOT NULL DEFAULT 0,
  extracted_text LONGTEXT,
  uploaded_at DATETIME(6),
  FOREIGN KEY (student_id) REFERENCES student(id)
);

CREATE TABLE IF NOT EXISTS paper_analysis (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  paper_id BIGINT NOT NULL UNIQUE,
  content LONGTEXT NOT NULL,
  partial_text BIT NOT NULL,
  FOREIGN KEY (paper_id) REFERENCES research_paper(id)
);

CREATE TABLE IF NOT EXISTS academic_note (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  student_id BIGINT NOT NULL,
  title VARCHAR(200) NOT NULL,
  topic VARCHAR(60) NOT NULL,
  content LONGTEXT NOT NULL,
  created_at DATETIME(6),
  FOREIGN KEY (student_id) REFERENCES student(id)
);
