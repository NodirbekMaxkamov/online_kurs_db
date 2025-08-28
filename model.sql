-- Active: 1755922286351@@127.0.0.1@5432@lesson3
CREATE DATABASE lesson3;

CREATE Table users(
    id SERIAL PRIMARY KEY,
    f_name VARCHAR(255) NOT NULL,
    l_name VARCHAR(255) NOT NULL,
    user_age INTEGER,
    email VARCHAR(255) UNIQUE,
    user_password VARCHAR(255),
    create_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE Table courses(
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    price NUMERIC(10,2),
    level VARCHAR(50),
    language VARCHAR(50),
    instructor_id INT REFERENCES users(id),
    create_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE Table lessons(
    id SERIAL PRIMARY KEY,
    course_id INT REFERENCES courses(id),
    title VARCHAR(255),
    video_url VARCHAR(500),
    content TEXT,
    order_number INT
);

CREATE Table certificates(
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(id),
    course_id INT REFERENCES courses(id),
    issued_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    certificate_url VARCHAR(500)
);

INSERT INTO users(f_name,l_name,user_age,email,user_password) VALUES
('Nodirbek','Maxkamov',20,'nodirbek@gmail.com','nodirbek123'),
('Qobilbek','Qochqorov',20,'qobilbek@gamil.com','qobilbek321'),
('Sardor','Eshmatov',21,'sardor@gmail.com','sardor78'),
('Xurshidbek','Yuldashev',20,'xurshid@gmail.com','xurshid0909');

SELECT * FROM users;

INSERT INTO Courses (title, description, price, level, language, instructor_id)
VALUES 
('Python Asoslari', 'Noldan Python ', 99.99, 'Beginner', 'Uzbek', 1),
('JavaScript Fundamentals', 'Frontend dasturlash', 120.00, 'Beginner', 'English', 2),
('Web Dasturlash', 'Web sayt yaratish', 150.50, 'Intermediate', 'Uzbek', 2),
('Data Science kirish', 'Pandas, NumPy va Matplotlib yordamida ma’lumotlarni tahlil qilish', 200.00, 'Intermediate', 'English', 3),
('Machine Learning', 'Scikit-learn va TensorFlow asosida mashina o‘rganish', 250.00, 'Advanced', 'English', 3);


INSERT INTO Lessons (course_id, title, video_url, content, order_number)
VALUES 
(1, 'Kirish darsi', 'https://example.com/python-intro', 'Python haqida umumiy tushuncha', 1),
(1, 'O‘zgaruvchilar', 'https://example.com/python-variables', 'Python o‘zgaruvchilari va ma’lumot turlari', 2),
(1, 'Shart operatorlari', 'https://example.com/python-ifelse', 'if, elif, else ishlatilishi', 3);

INSERT INTO Lessons (course_id, title, video_url, content, order_number)
VALUES 
(2, 'HTML asoslari', 'https://example.com/html-basics', 'HTML teglari va tuzilishi', 1),
(2, 'CSS asoslari', 'https://example.com/css-basics', 'Saytni chiroyli qilish uchun CSS', 2),
(2, 'JavaScript kirish', 'https://example.com/js-intro', 'JavaScript dasturlash tili asoslari', 3);


INSERT INTO Certificates (user_id, course_id, certificate_url)
VALUES
(1, 1, 'https://example.com/certificates/python-ali.pdf'),
(2, 1, 'https://example.com/certificates/python-dilnoza.pdf'),
(1, 2, 'https://example.com/certificates/web-ali.pdf');




SELECT DISTINCT u.id, u.f_name, u.l_name, u.email
FROM users u
JOIN courses c ON u.id = c.instructor_id;


SELECT * FROM courses;



