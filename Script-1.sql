-- STEP 1: TẠO DATABASE (Cơ sở dữ liệu)
-- Tạo một database tên là 'hoc_mysql'
CREATE DATABASE hoc_mysql;

-- Chọn database vừa tạo để làm việc (Bắt buộc phải có câu này trước khi tạo bảng)
USE hoc_mysql;


-- 1. Tạo bảng người dùng (users)
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten VARCHAR(100) NOT NULL,
    sdt VARCHAR(15),
    email VARCHAR(100),
    born DATE -- Lưu ngày tháng năm sinh (Định dạng: YYYY-MM-DD)
);

-- 2. Tạo bảng bài viết (posts)
CREATE TABLE posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    user_id INT, -- Khóa ngoại liên kết tới bảng users
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- 3. Tạo bảng bình luận (comments) để phục vụ cho câu hỏi số 3 của bạn
CREATE TABLE comments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    content TEXT NOT NULL,
    post_id INT, -- Bình luận này thuộc bài viết nào
    user_id INT, -- Ai là người bình luận
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Thêm người dùng
INSERT INTO users (ten, sdt, email, born) VALUES 
('Nguyen Van A', '0912345678', 'anv@gmail.com', '2000-05-15'),
('Tran Thi B', '0987654321', 'btt@gmail.com', '1998-10-20');

-- Thêm bài viết (Bài viết 1 của ông A, bài viết 2 của bà B)
INSERT INTO posts (title, content, user_id) VALUES 
('Hoc MySQL rat de', 'Noi dung huong dan hoc MySQL cho nguoi moi...', 1),
('Lap trinh C++ nang cao', 'Huong dan ket noi C++ voi database...', 2);

-- Thêm bình luận vào bài viết số 1
INSERT INTO comments (content, post_id, user_id) VALUES 
('Bai viet rat hay va bo ich!', 1, 2), -- Bà B cmt vào bài ông A
('Cam on ban da chia se.', 1, 1);     -- Ông A tu cmt vao bai cua minh

SELECT 
    p.title AS 'Tieu De', 
    p.content AS 'Noi Dung', 
    u.ten AS 'Ten Tac Gia', 
    u.email AS 'Email Tac Gia'
FROM posts p
INNER JOIN users u ON p.user_id = u.id;

SELECT 
    c.content AS 'Noi Dung Binh Luan',
    u.ten AS 'Nguoi Binh Luan'
FROM comments c
INNER JOIN users u ON c.user_id = u.id
WHERE c.post_id = 1; 















