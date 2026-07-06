-- AI Flashcard Generator Database Schema

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE
);

-- Create indexes for faster lookups
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);

-- Organizes materials by subject/topic

CREATE TABLE subjects (
    subject_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    subject_name VARCHAR(100) NOT NULL,
    description TEXT,
    color VARCHAR(7) DEFAULT '#A9c191', -- Default color
    icon VARCHAR(50), -- Icon for UI
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Index for faster subject queries by user
CREATE INDEX idx_subjects_user_id ON subjects(user_id);
CREATE INDEX idx_subjects_name ON subjects(subject_name);


-- Stores uploaded (via pdf) or entered study materials
CREATE TABLE materials (
    material_id SERIAL PRIMARY KEY,
    subject_id INTEGER NOT NULL REFERENCES subjects(subject_id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL, -- Extracted text content
    file_name VARCHAR(255), -- Original filename iff uploaded
    file_path VARCHAR(500), -- Path to file (on my server or on the cloud)
    file_type VARCHAR(50), -- pdf, txt, docx, etc.
    file_size INTEGER, -- Size in bytes
    word_count INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for materials
CREATE INDEX idx_materials_subject_id ON materials(subject_id);
CREATE INDEX idx_materials_created_at ON materials(created_at DESC);


-- Stores the AI generated question-answer pairs
CREATE TABLE flashcards (
    flashcard_id SERIAL PRIMARY KEY,
    material_id INTEGER NOT NULL REFERENCES materials(material_id) ON DELETE CASCADE,
    question TEXT NOT NULL,
    answer TEXT NOT NULL,
    difficulty VARCHAR(20) DEFAULT 'medium', -- easy, medium, hard
    tags TEXT[], -- Array of tags for categorization
    times_reviewed INTEGER DEFAULT 0,
    times_correct INTEGER DEFAULT 0,
    times_incorrect INTEGER DEFAULT 0,
    confidence INTEGER DEFAULT 0, -- 0-100 scale
    next_review_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for efficient queries
CREATE INDEX idx_flashcards_material_id ON flashcards(material_id);
CREATE INDEX idx_flashcards_next_review ON flashcards(next_review_date) 
    WHERE next_review_date IS NOT NULL;
CREATE INDEX idx_flashcards_difficulty ON flashcards(difficulty);

-- Tracks user study progress
CREATE TABLE study_sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    subject_id INTEGER REFERENCES subjects(subject_id) ON DELETE SET NULL,
    flashcards_reviewed INTEGER DEFAULT 0,
    correct_answers INTEGER DEFAULT 0,
    incorrect_answers INTEGER DEFAULT 0,
    duration_seconds INTEGER DEFAULT 0, -- Session duration
    study_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

-- Indexes for study sessions
CREATE INDEX idx_study_sessions_user_id ON study_sessions(user_id);
CREATE INDEX idx_study_sessions_date ON study_sessions(study_date DESC);


-- CREATE TRIGGERS FOR AUTO-UPDATING timestamps

-- Function to update updated_at column
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Apply trigger to all tables with updated_at
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_subjects_updated_at BEFORE UPDATE ON subjects
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_materials_updated_at BEFORE UPDATE ON materials
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_flashcards_updated_at BEFORE UPDATE ON flashcards
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- FULL-TEXT SEARCH for materials (not mandatory but makes searching simpler)
CREATE INDEX idx_materials_content_search ON materials
    USING GIN (to_tsvector('english', content));

-- SAMPLE DATA (for development and testing)

-- Insert a sample user (password: 'password123' hashed with bcrypt - this is a real hash example I generated)
INSERT INTO users (username, email, password_hash)
VALUES ('demo_user', 'demo@example.com', '$2b$10$5cWaBs3YNCfv.Dj0MYsW.eyY12A2pHe9P.zGT0ULrPqHY0JHe0C.m');

-- Insert a sample subject
INSERT INTO subjects (user_id, subject_name, description, color)
VALUES 
    (1, 'Computer Science', 'Fundamentals of Computer Science', '#2ecc71'),
    (1, 'Mathematics', 'Calculus and Linear Algebra', '#3498db');

-- Insert sample materials
INSERT INTO materials (subject_id, title, content)
VALUES 
    (1, 'Introduction to Algorithms', 'An algorithm is a step-by-step procedure for solving a problem. Algorithms are fundamental to computer science and programming. They can be expressed in many forms, including pseudocode, flowcharts, and programming languages.'),
    (2, 'Calculus Basics', 'Calculus is the mathematical study of continuous change. The two main branches are differential calculus and integral calculus. Differential calculus concerns rates of change and slopes of curves. Integral calculus concerns accumulation of quantities and areas under curves.');

-- Insert sample flashcards
INSERT INTO flashcards (material_id, question, answer, difficulty)
VALUES 
    (1, 'What is an algorithm?', 'A step-by-step procedure for solving a problem.', 'easy'),
    (1, 'What are three ways algorithms can be expressed?', 'Pseudocode, flowcharts, and programming languages.', 'medium'),
    (2, 'What are the two main branches of calculus?', 'Differential calculus and integral calculus.', 'easy');