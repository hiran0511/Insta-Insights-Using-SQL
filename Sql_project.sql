USE MY_SQL_PROJECT;
CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    account_type VARCHAR(20) NOT NULL CHECK(account_type IN
    ('Personal', 'Business', 'Creator')),
    created_at DATETIME
);
DESC Users;
INSERT INTO Users (user_id, username, full_name, email, account_type, created_at) VALUES
(1, 'arjun_k', 'Arjun Kumar', 'arjun@example.com', 'Personal', '2023-01-01'),
(2, 'priya_r', 'Priya Reddy', 'priya@example.com', 'Creator', '2023-01-05'),
(3, 'vijay_m', 'Vijay Mohan', 'vijay@example.com', 'Business', '2023-02-01'),
(4, 'sneha_s', 'Sneha Suresh', 'sneha@example.com', 'Personal', '2023-02-12'),
(5, 'karthik_g', 'Karthik Gopal', 'karthik@example.com', 'Creator', '2023-02-20'),
(6, 'meena_d', 'Meena Devi', 'meena@example.com', 'Personal', '2023-03-01'),
(7, 'ravi_t', 'Ravi Teja', 'ravi@example.com', 'Business', '2023-03-10'),
(8, 'keerthi_v', 'Keerthi Varma', 'keerthi@example.com', 'Personal', '2023-03-12'),
(9, 'santosh_r', 'Santosh Reddy', 'santosh@example.com', 'Creator', '2023-03-20'),
(10, 'deepa_p', 'Deepa Priya', 'deepa@example.com', 'Personal', '2023-04-01'),
(11, 'arvind_k', 'Arvind Krishna', 'arvind@example.com', 'Business', '2023-04-12'),
(12, 'lakshmi_m', 'Lakshmi Menon', 'lakshmi@example.com', 'Personal', '2023-04-20'),
(13, 'rajiv_g', 'Rajiv Goud', 'rajiv@example.com', 'Creator', '2023-05-01'),
(14, 'geetha_s', 'Geetha Sree', 'geetha@example.com', 'Personal', '2023-05-10'),
(15, 'varun_r', 'Varun Raj', 'varun@example.com', 'Business', '2023-05-20'),
(16, 'pooja_k', 'Pooja Kumari', 'pooja@example.com', 'Personal', '2023-06-01'),
(17, 'akhil_n', 'Akhil Nair', 'akhil@example.com', 'Creator', '2023-06-12'),
(18, 'usha_r', 'Usha Rani', 'usha@example.com', 'Personal', '2023-06-20'),
(19, 'suresh_p', 'Suresh Prasad', 'suresh@example.com', 'Business', '2023-07-01'),
(20, 'divya_t', 'Divya Teja', 'divya@example.com', 'Creator', '2023-07-05'),
(21, 'manoj_k', 'Manoj Kumar', 'manoj@example.com', 'Personal', '2023-07-15'),
(22, 'anitha_s', 'Anitha Sree', 'anitha@example.com', 'Business', '2023-08-01'),
(23, 'vivek_g', 'Vivek Goud', 'vivek@example.com', 'Creator', '2023-08-12'),
(24, 'rekha_p', 'Rekha Priya', 'rekha@example.com', 'Personal', '2023-08-20'),
(25, 'ajay_m', 'Ajay Mohan', 'ajay@example.com', 'Business', '2023-09-01'),
(26, 'radha_r', 'Radha Reddy', 'radha@example.com', 'Personal', '2023-09-10'),
(27, 'sanjay_t', 'Sanjay Teja', 'sanjay@example.com', 'Creator', '2023-09-20'),
(28, 'lavanya_s', 'Lavanya Sree', 'lavanya@example.com', 'Personal', '2023-10-01'),
(29, 'bharath_g', 'Bharath Goud', 'bharath@example.com', 'Business', '2023-10-12'),
(30, 'anil_k', 'Anil Kumar', 'anil@example.com', 'Personal', '2023-10-20');
Select *from Users;

CREATE TABLE Posts (
    post_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    caption TEXT,
    image_url VARCHAR(255) NOT NULL,
    created_at DATETIME,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
DESC posts;
INSERT INTO Posts (post_id, user_id, caption, image_url, created_at) VALUES
(1, 1, 'First day at college', 'img1.jpg', '2023-01-05 10:15:00'),
(2, 2, 'College canteen food is the best', 'img2.jpg', '2023-01-07 08:30:00'),
(3, 3, 'Trip to Ooty with friends', 'img3.jpg', '2023-02-10 18:45:00'),
(4, 4, 'Cricket match at college ground', 'img4.jpg', '2023-02-15 09:20:00'),
(5, 5, 'Family trip to Tirupati temple', 'img5.jpg', '2023-03-01 12:10:00'),
(6, 6, 'Hackathon at college coding lab', 'img6.jpg', '2023-03-12 16:05:00'),
(7, 7, 'Playing cricket with school friends', 'img7.jpg', '2023-03-20 14:50:00'),
(8, 8, 'Food festival in Hyderabad', 'img8.jpg', '2023-04-02 19:15:00'),
(9, 9, 'Ugadi festival celebration at home', 'img9.jpg', '2023-04-14 09:40:00'),
(10, 10, 'College trip to Chennai Marina Beach', 'img10.jpg', '2023-04-22 18:30:00'),
(11, 11, 'Friends forever group picture', 'img11.jpg', '2023-05-01 11:20:00'),
(12, 12, 'My pet is enjoying food', 'img12.jpg', '2023-05-10 07:45:00'),
(13, 13, 'Cultural festival at college', 'img13.jpg', '2023-05-18 15:05:00'),
(14, 14, 'Monsoon trip to Kerala', 'img14.jpg', '2023-06-01 08:25:00'),
(15, 15, 'Graduation day at college', 'img15.jpg', '2023-06-10 13:50:00'),
(16, 16, 'Fitness and healthy food', 'img16.jpg', '2023-06-15 06:10:00'),
(17, 17, 'Dance practice for annual festival', 'img17.jpg', '2023-07-02 20:40:00'),
(18, 18, 'Kerala backwaters trip memories', 'img18.jpg', '2023-07-09 17:20:00'),
(19, 19, 'Diwali festival at home', 'img19.jpg', '2023-11-12 21:00:00'),
(20, 20, 'Project demo day at college', 'img20.jpg', '2023-11-20 10:05:00'),
(21, 21, 'Ganesh festival decoration at hostel', 'img21.jpg', '2024-09-10 07:55:00'),
(22, 22, 'Night out with college friends', 'img22.jpg', '2024-09-20 23:15:00'),
(23, 23, 'Learning guitar during trip', 'img23.jpg', '2024-10-02 18:35:00'),
(24, 24, 'Art exhibition at cultural festival', 'img24.jpg', '2024-10-12 11:50:00'),
(25, 25, 'South Indian food thali', 'img25.jpg', '2024-11-01 13:10:00'),
(26, 26, 'Pongal festival vibes in college', 'img26.jpg', '2024-01-15 09:05:00'),
(27, 27, 'Watching IPL cricket live', 'img27.jpg', '2024-04-05 20:15:00'),
(28, 28, 'My first painting at art festival', 'img28.jpg', '2024-07-21 16:25:00'),
(29, 29, 'Hyderabad biryani is the best food', 'img29.jpg', '2024-08-13 14:55:00'),
(30, 30, 'Travel and trip diaries with friends', 'img30.jpg', '2024-12-30 10:45:00');
Select *from Posts;
 CREATE TABLE Likes (
    like_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    post_id INT NOT NULL,
    liked_at DATETIME,
    UNIQUE(user_id, post_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (post_id) REFERENCES Posts(post_id)
);
DESC Likes;
INSERT INTO Likes (user_id, post_id, liked_at) VALUES
(1, 3, '2023-02-11 09:20:00'),
(2, 1, '2023-01-06 12:15:00'),
(3, 2, '2023-01-08 10:45:00'),
(4, 5, '2023-03-02 14:10:00'),
(5, 4, '2023-02-16 11:30:00'),
(6, 6, '2023-03-13 17:05:00'),
(7, 3, '2023-02-12 08:25:00'),
(8, 10, '2023-04-23 19:40:00'),
(9, 5, '2023-03-01 15:50:00'),
(10, 2, '2023-01-07 18:20:00'),
(11, 7, '2023-03-21 16:00:00'),
(12, 8, '2023-04-03 20:10:00'),
(13, 9, '2023-04-14 10:00:00'),
(14, 10, '2023-04-23 08:45:00'),
(15, 15, '2023-06-11 12:30:00'),
(16, 16, '2023-06-16 07:15:00'),
(17, 13, '2023-05-19 14:40:00'),
(18, 14, '2023-06-02 09:10:00'),
(19, 19, '2023-11-13 22:15:00'),
(20, 20, '2023-11-21 11:55:00'),
(21, 21, '2024-09-11 08:25:00'),
(22, 22, '2024-09-21 23:40:00'),
(23, 23, '2024-10-03 19:30:00'),
(24, 24, '2024-10-13 12:20:00'),
(25, 25, '2024-11-02 14:35:00'),
(26, 26, '2024-01-16 09:15:00'),
(27, 27, '2024-04-06 21:25:00'),
(28, 28, '2024-07-22 17:45:00'),
(29, 29, '2024-08-14 15:10:00'),
(30, 30, '2024-12-31 11:05:00');
Select *from likes;
CREATE TABLE Comments (
    comment_id INT PRIMARY KEY AUTO_INCREMENT,
    post_id INT NOT NULL,
    user_id INT NOT NULL,
    comment_text TEXT NOT NULL,
    commented_at DATETIME,
    FOREIGN KEY (post_id) REFERENCES Posts(post_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
DESC COMMENTS;
INSERT INTO Comments (post_id, user_id, comment_text, commented_at) VALUES
(1, 2, 'College days are the best memories', '2023-01-05 11:00:00'),
(2, 3, 'Food at college canteen is always good', '2023-01-07 09:15:00'),
(3, 4, 'Trip looks amazing with friends', '2023-02-10 19:10:00'),
(4, 5, 'Great cricket match at college ground', '2023-02-15 10:05:00'),
(5, 6, 'Family trip to temple is peaceful', '2023-03-01 13:00:00'),
(6, 7, 'College hackathon was very exciting', '2023-03-12 17:20:00'),
(7, 8, 'Playing cricket with friends is fun', '2023-03-20 15:30:00'),
(8, 9, 'Food festival had so many varieties', '2023-04-02 20:00:00'),
(9, 10, 'Ugadi festival decorations are beautiful', '2023-04-14 10:15:00'),
(10, 11, 'College trip to Chennai beach was great', '2023-04-22 19:00:00'),
(11, 12, 'Friends group photo is so nice', '2023-05-01 11:45:00'),
(12, 13, 'Cute pet and nice food together', '2023-05-10 08:10:00'),
(13, 14, 'College cultural festival was grand', '2023-05-18 15:40:00'),
(14, 15, 'Trip to Kerala during monsoon is special', '2023-06-01 09:05:00'),
(15, 16, 'Graduation day at college is unforgettable', '2023-06-10 14:30:00'),
(16, 17, 'Fitness improves with healthy food', '2023-06-15 06:40:00'),
(17, 18, 'Dance practice for college festival was fun', '2023-07-02 21:15:00'),
(18, 19, 'Kerala backwaters trip looks peaceful', '2023-07-09 18:00:00'),
(19, 20, 'Diwali festival at home looks bright', '2023-11-12 21:40:00'),
(20, 21, 'College project demo was excellent', '2023-11-20 10:30:00'),
(21, 22, 'Ganesh festival in hostel looks colorful', '2024-09-10 08:20:00'),
(22, 23, 'College friends night out is memorable', '2024-09-20 23:50:00'),
(23, 24, 'Learning guitar during trip is interesting', '2024-10-02 19:00:00'),
(24, 25, 'Art exhibition at cultural festival was inspiring', '2024-10-12 12:40:00'),
(25, 26, 'South Indian thali is the best food', '2024-11-01 13:40:00'),
(26, 27, 'Pongal festival in college was well celebrated', '2024-01-15 09:30:00'),
(27, 28, 'Watching IPL cricket live was thrilling', '2024-04-05 20:45:00'),
(28, 29, 'Art festival gave platform to many talents', '2024-07-21 16:50:00'),
(29, 30, 'Hyderabad biryani is my favorite food', '2024-08-13 15:20:00'),
(30, 1, 'Travel trip diaries with friends are the best', '2024-12-30 11:10:00');
Select *from Comments;
CREATE TABLE Followers (
    follower_id INT NOT NULL,
    following_id INT NOT NULL,
    followed_at DATETIME,
    PRIMARY KEY (follower_id, following_id),
    FOREIGN KEY (follower_id) REFERENCES Users(user_id),
    FOREIGN KEY (following_id) REFERENCES Users(user_id)
);
DESC FOLLOWERS;
INSERT INTO Followers (follower_id, following_id, followed_at) VALUES
(4, 5, '2023-07-01 10:00:00'), 
(5, 4, '2023-07-01 11:00:00'),
(1, 4, '2023-07-02 09:00:00'), 
(2, 4, '2023-07-02 09:30:00'), 
(3, 4, '2023-07-02 10:00:00'), 
(6, 4, '2023-07-02 11:00:00'), 
(7, 4, '2023-07-02 11:30:00'), 
(8, 4, '2023-07-02 12:00:00'),
(1, 2, '2023-07-03 08:00:00'),
(3, 2, '2023-07-03 08:30:00'), 
(6, 2, '2023-07-03 09:00:00'), 
(7, 2, '2023-07-03 09:30:00'),
(1, 3, '2023-07-04 08:00:00'),
(2, 5, '2023-07-04 09:00:00'), 
(6, 7, '2023-07-04 09:30:00'), 
(9, 1, '2023-07-05 10:00:00'); 
Select *from followers;
CREATE TABLE Messages (
    message_id INT PRIMARY KEY AUTO_INCREMENT,
    sender_id INT NOT NULL,
    receiver_id INT NOT NULL,
    message_text TEXT NOT NULL,
    sent_at DATETIME,
    FOREIGN KEY (sender_id) REFERENCES Users(user_id),
    FOREIGN KEY (receiver_id) REFERENCES Users(user_id)
);
DESC Messages;
INSERT INTO Messages (sender_id, receiver_id, message_text, sent_at) VALUES
(1, 2, 'Hey Meena, how are you?', '2023-07-10 09:00:00'),
(2, 1, 'I am good Arjun, what about you?', '2023-07-10 09:05:00'),
(1, 2, 'Doing well, let’s meet tomorrow.', '2023-07-10 09:10:00'),
(4, 2, 'Meena, did you check the new post?', '2023-07-11 10:00:00'),
(2, 4, 'Yes Paris, it’s trending!', '2023-07-11 10:05:00'),
(4, 3, 'Kavya, let’s collaborate on reels.', '2023-07-11 11:00:00'),
(3, 4, 'Sure, I would love to!', '2023-07-11 11:10:00'),
(4, 5, 'Ramesh, nice travel pics!', '2023-07-11 12:00:00'),
(5, 4, 'Thanks Paris, planning another trip soon.', '2023-07-11 12:05:00'),
(6, 3, 'Hi Kavya, long time no see!', '2023-07-12 08:00:00'),
(6, 3, 'Are you free this weekend?', '2023-07-12 08:15:00'),
(8, 7, 'Sita, can you help me with the project?', '2023-07-13 14:00:00'),
(7, 8, 'Sure Manoj, send me the details.', '2023-07-13 14:10:00'),
(9, 1, 'Hi Arjun, do you remember me?', '2023-07-14 09:00:00'),
(2, 3, 'Kavya, let’s study together for exams.', '2023-07-15 18:00:00'),
(3, 2, 'Yes, let’s meet at library tomorrow.', '2023-07-15 18:05:00'),
(7, 6, 'Rahul, when is the football match?', '2023-07-15 19:00:00'),
(6, 7, 'On Sunday, I will text you the time.', '2023-07-15 19:05:00');
select *from Messages;
select *from likes;

SELECT username, account_type FROM Users;

SELECT account_type, COUNT(*) AS total_users
FROM Users
GROUP BY account_type;

SELECT post_id, caption 
FROM Posts 
WHERE caption LIKE '%trip%';

SELECT p.post_id, COUNT(l.like_id) AS total_likes
FROM Posts p
LEFT JOIN Likes l ON p.post_id = l.post_id
GROUP BY p.post_id;

SELECT p.post_id, p.caption
FROM Posts p
LEFT JOIN Likes l ON p.post_id = l.post_id
WHERE l.post_id IS NULL;

SELECT u.username
FROM Users u
JOIN Comments c ON u.user_id = c.user_id
GROUP BY u.username
ORDER BY COUNT(c.comment_id) DESC
LIMIT 1;

SELECT comment_id, comment_text FROM Comments
WHERE comment_text LIKE '%festival%';

SELECT u.username, COUNT(f.follower_id) AS followers_count
FROM Users u
LEFT JOIN Followers f ON u.user_id = f.following_id
GROUP BY u.username
ORDER BY followers_count DESC;

SELECT u1.username AS user1, u2.username AS user2
FROM Followers f1
JOIN Followers f2 
  ON f1.follower_id = f2.following_id 
 AND f1.following_id = f2.follower_id
JOIN Users u1 ON f1.follower_id = u1.user_id
JOIN Users u2 ON f1.following_id = u2.user_id;

SELECT u.username
FROM Users u
LEFT JOIN Followers f ON u.user_id = f.following_id
WHERE f.follower_id IS NULL;

SELECT u.username, COUNT(m.message_id) AS total_sent
FROM Users u
JOIN Messages m ON u.user_id = m.sender_id
GROUP BY u.username
ORDER BY total_sent DESC
LIMIT 1;

SELECT u1.username AS sender, u2.username AS receiver, COUNT(m.message_id) AS total_msgs
FROM Messages m
JOIN Users u1 ON m.sender_id = u1.user_id
JOIN Users u2 ON m.receiver_id = u2.user_id
GROUP BY u1.username, u2.username
ORDER BY total_msgs DESC
LIMIT 1;

SELECT u.username, COUNT(m.message_id) AS msg_count
FROM Users u
LEFT JOIN Messages m ON u.user_id = m.sender_id OR u.user_id = m.receiver_id
GROUP BY u.username
HAVING msg_count <= 2;

SELECT u.username, COUNT(l.like_id) AS total_likes
FROM Likes l
JOIN Users u ON l.user_id = u.user_id
GROUP BY u.username
ORDER BY total_likes DESC
LIMIT 5;


truncate Users;
Show tables;
drop database my_sql_project;
use my_sql_project;


