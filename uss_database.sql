drop database password_manager_app;
create database password_manager_app;
use password_manager_app;



create table users (
user_id INT PRIMARY KEY,
username varchar(100),
pswd varchar(100),
grp JSON,
question_id int,
answers text(100)
);

create table questions(
question_id int primary key,
question_text text 
);

create table admins(
admin_id int primary key,
admin_username varchar(100),
pswd_admin varchar(100)
);



create table faqs(
faq_id int primary key,
question text,
answer text
);

create table passwords(
password_id int primary key,
user_id int,
application_name text,
account_user_name text,
application_password varchar(100),
datetime_added datetime DEFAULT CURRENT_TIMESTAMP,
pswd_strength int, 
year1 VARCHAR(100) default NULL,
year2 VARCHAR(100) default null,
year3 VARCHAR(100) default NULL,
year4 VARCHAR(100) default NULL,
year5 VARCHAR(100) default NULL,
foreign key(user_id) references users(user_id) on delete cascade 
);

create table group_members(
group_name varchar(500),
user_id int,
admin_status bool,
password_id int,
primary key(group_name,user_id),
foreign key (user_id) references users(user_id) on delete cascade,
foreign key (password_id) references passwords(password_id) on delete cascade
);

INSERT INTO questions (question_id, question_text) VALUES
(1,  'What was the name of your first pet?'),
(2,  'What is your mother\'s maiden name?'),
(3,  'In what city were you born?'),
(4,  'What was the name of your elementary school?'),
(5,  'What is your favorite book?'),
(6,  'What is your favorite food?'),
(7,  'What was the make of your first car?'),
(8,  'What is your father\'s middle name?'),
(9,  'What street did you grow up on?'),
(10, 'What is the name of your childhood best friend?'),
(11, 'What was your first employer?'),
(12, 'What is your favorite color?'),
(13, 'Where did you go on your first vacation?'),
(14, 'What was the name of your first teacher?'),
(15, 'What was the name of your high school mascot?');


INSERT INTO users (user_id, username, pswd, grp, question_id, answers) VALUES
(1,  'alice',     'sha256$3a7bd3f2c1e4b8d9a6f4b2c1e9d0f7a3b4c5d6e7f8a9b0c1d2e3f4a5b6c7d8e', '[{"group_id":1,"name":"tech_club","role":"member"},{"group_id":3,"name":"book_club","role":"admin"}]', 1,  'mittens'),
(2,  'bob',       'sha256$9f2e1d3c4b5a6f7890a1b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f89012345678', '[{"group_id":2,"name":"dev_team","role":"admin"}]', 2,  'kumar'),
(3,  'charlie',   'sha256$a1b2c3d4e5f6978877665544332211aa99bb88cc77dd66ee55ff44aa33bb22cc', '[{"group_id":1,"name":"tech_club","role":"admin"},{"group_id":4,"name":"sports","role":"member"}]', 3,  'mumbai'),
(4,  'diana',     'sha256$b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8901234567890abcdef1234567890ab', '[{"group_id":5,"name":"design","role":"member"}]', 4,  'willow_elementary'),
(5,  'akshat',    'sha256$c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8901234567890abcdef1234567890abcd', '[{"group_id":2,"name":"dev_team","role":"member"},{"group_id":6,"name":"club_admins","role":"admin"}]', 5,  'the_alchemist'),
(6,  'eve',       'sha256$d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8901234567890abcdef1234567890abcde', '[{"group_id":3,"name":"book_club","role":"member"}]', 6,  'pizza'),
(7,  'frank',     'sha256$e5f6a7b8c9d0e1f2a3b4c5d6e7f8901234567890abcdef1234567890abcdef', '[{"group_id":4,"name":"sports","role":"admin"}]', 7,  'honda'),
(8,  'grace',     'sha256$f6a7b8c9d0e1f2a3b4c5d6e7f8901234567890abcdef1234567890abcdef01', '[{"group_id":5,"name":"design","role":"admin"},{"group_id":1,"name":"tech_club","role":"member"}]', 8,  'rajesh'),
(9,  'henry',     'sha256$07a8b9c0d1e2f3a4b5c6d7e8f90123456789abcdef0123456789abcdef012345', '[{"group_id":6,"name":"club_admins","role":"member"}]', 9,  'oak_street'),
(10, 'ivy',       'sha256$18b9c0d1e2f3a4b5c6d7e8f90123456789abcdef0123456789abcdef01234567', '[{"group_id":7,"name":"interns","role":"member"},{"group_id":2,"name":"dev_team","role":"member"}]', 10, 'samir'),
(11, 'jack',      'sha256$29c0d1e2f3a4b5c6d7e8f90123456789abcdef0123456789abcdef0123456789', '[{"group_id":7,"name":"interns","role":"admin"}]', 11, 'startup_inc'),
(12, 'karen',     'sha256$3ad1e2f3a4b5c6d7e8f90123456789abcdef0123456789abcdef0123456789a', '[{"group_id":8,"name":"hr","role":"member"}]', 12, 'blue'),
(13, 'liam',      'sha256$4be2f3a4b5c6d7e8f90123456789abcdef0123456789abcdef0123456789ab', '[{"group_id":9,"name":"travel","role":"member"}]', 13, 'goa'),
(14, 'maria',     'sha256$5cf3a4b5c6d7e8f90123456789abcdef0123456789abcdef0123456789abc', '[{"group_id":5,"name":"design","role":"member"},{"group_id":9,"name":"travel","role":"admin"}]', 14, 'mrs_singh'),
(15, 'nathan',    'sha256$6d04b5c6d7e8f90123456789abcdef0123456789abcdef0123456789abcd012', '[{"group_id":4,"name":"sports","role":"member"}]', 15, 'tigers');




INSERT INTO admins (admin_id, admin_username, pswd_admin) VALUES
(1, 'superadmin', 'sha256$9d8f7c6b5a4a392817263544132415263748596a1b2c3d4e5f6a7b8c9d0e1f2'),
(2, 'akshat_admin', 'sha256$2b4c6d8e9f0a1b2c3d4e5f60718293a4b5c6d7e8f9a0b1c2d3e4f5061728394a'),
(3, 'grace_admin', 'sha256$1a2b3c4d5e6f7081928374655647382910abcdeffedcba0123456789abcdef12'),
(4, 'tech_admin', 'sha256$0a9b8c7d6e5f4a3b2c1d0e9f8a7b6c5d4e3f2a1908273645546372819abcdef0'),
(5, 'security_admin', 'sha256$abcdef9876543210fedcba0192837465546372810a9b8c7d6e5f4a3b2c1d0e9'),
(6, 'system_admin', 'sha256$f0e1d2c3b4a5968778695a4b3c2d1e0f9a8b7c6d5e4f3a291817263544132415'),
(7, 'backup_admin', 'sha256$1234567890abcdef1234567890abcdef1234567890abcdef1234567890abcdef'),
(8, 'dev_admin', 'sha256$abcdefabcdefabcdefabcdefabcdefabcdefabcdefabcdefabcdefabcdefabcd'),
(9, 'hr_admin', 'sha256$9876543210abcdef9876543210abcdef9876543210abcdef9876543210abcdef'),
(10, 'design_admin', 'sha256$fedcba0123456789fedcba0123456789fedcba0123456789fedcba0123456789'),
(11, 'network_admin', 'sha256$aabbccddeeff00112233445566778899aabbccddeeff00112233445566778899'),
(12, 'ops_admin', 'sha256$ffeeddccbbaa99887766554433221100ffeeddccbbaa99887766554433221100'),
(13, 'data_admin', 'sha256$abcdefabcdefabcdefabcdefabcdefabcdefabcdefabcdefabcdefabcdefabcd'),
(14, 'app_admin', 'sha256$a1b2c3d4e5f6978877665544332211aa99bb88cc77dd66ee55ff44aa33bb22cc'),
(15, 'book_admin', 'sha256$c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8901234567890abcdef1234567890abcd');

INSERT INTO faqs (faq_id, question, answer) VALUES
(1, 'How do I reset my password?', 'Go to Settings > Account > Reset Password.'),
(2, 'How can I share passwords with my group?', 'Navigate to the group page and click "Share Password".'),
(3, 'Is my data encrypted?', 'Yes, all data is AES-256 encrypted before storage.'),
(4, 'How do I delete my account?', 'Contact admin or go to Account Settings > Delete Account.'),
(5, 'Can I view my password history?', 'Yes, under each password entry, previous versions are visible.'),
(6, 'How can I recover a deleted password?', 'Deleted passwords can be restored within 7 days from Trash.'),
(7, 'Can I have multiple admins in a group?', 'Yes, multiple members can have admin privileges.'),
(8, 'How do I add a new group?', 'Go to Groups > Create New Group.'),
(9, 'What is password strength score?', 'It indicates how secure your password is (0–100).'),
(10, 'How often should I change passwords?', 'It’s recommended every 90 days.'),
(11, 'Can admins see my personal passwords?', 'No, only shared passwords are visible to admins.'),
(12, 'How to enable two-factor authentication?', 'Go to Settings > Security > Enable 2FA.'),
(13, 'Why is my password marked weak?', 'It may be too short or similar to previous passwords.'),
(14, 'Can I import passwords from browsers?', 'Yes, import from Chrome or Firefox via Settings > Import.'),
(15, 'What happens when a user leaves a group?', 'Access to shared passwords is automatically revoked.');

INSERT INTO passwords (password_id, user_id, application_name, account_user_name, application_password, pswd_strength, year1, year2, year3, year4, year5)
VALUES
(1, 1, 'Gmail', 'alice123', 'al!ce2025', 82, 'al!ce2021', 'al!ce2022', 'al!ce2023', 'al!ce2024', 'al!ce2025'),
(2, 2, 'GitHub', 'bob_dev', 'b0bC@de!', 91, 'bob123', 'bob2022', 'b0bC@de', NULL, NULL),
(3, 3, 'LinkedIn', 'charlie.tech', 'Ch@rl!e89', 87, 'charlie1', 'charlie22', 'Ch@rl!e89', NULL, NULL),
(4, 4, 'Figma', 'diana.design', 'D!ana2025', 76, 'D!ana2023', 'D!ana2024', NULL, NULL, NULL),
(5, 5, 'AWS', 'akshat_dev', 'Ak$hatCSE27', 94, 'Ak$hat2022', 'Ak$hat2023', 'Ak$hat2024', 'Ak$hatCSE27', NULL),
(6, 6, 'Spotify', 'eve.music', 'Ev#Tune', 72, 'Eve2022', 'Eve2023', NULL, NULL, NULL),
(7, 7, 'Twitter', 'frank_t', 'Fr@nky2025', 81, 'Fr@nky2023', 'Fr@nky2024', NULL, NULL, NULL),
(8, 8, 'Adobe', 'grace_design', 'Gr@ceArt!', 88, 'Gr@ce2022', 'Gr@ce2023', 'Gr@ceArt!', NULL, NULL),
(9, 9, 'Slack', 'henry.work', 'H#nry2025', 84, 'H#nry2022', 'H#nry2023', NULL, NULL, NULL),
(10, 10, 'Zoom', 'ivy.team', '1vyM33t', 79, '1vy2023', '1vyM33t', NULL, NULL, NULL),
(11, 11, 'Notion', 'jack.notes', 'J@ckOrg!', 85, 'J@ck2023', 'J@ck2024', 'J@ckOrg!', NULL, NULL),
(12, 12, 'HR Portal', 'karen.hr', 'Blue#HR', 68, 'Blue2022', 'Blue#HR', NULL, NULL, NULL),
(13, 13, 'MakeMyTrip', 'liam.travel', 'Go@2025', 77, 'Go@2023', 'Go@2024', 'Go@2025', NULL, NULL),
(14, 14, 'Canva', 'maria.design', 'M@riaCan', 83, 'M@ria2023', 'M@ria2024', NULL, NULL, NULL),
(15, 15, 'ESPN', 'nathan_sport', 'Tiger@25', 80, 'Tiger@21', 'Tiger@22', 'Tiger@23', 'Tiger@24', 'Tiger@25');

INSERT INTO group_members (group_name, user_id, admin_status, password_id) VALUES
('tech_club', 1, FALSE, 1),
('book_club', 1, TRUE, 6),
('dev_team', 2, TRUE, 2),
('tech_club', 3, TRUE, 3),
('sports', 3, FALSE, 15),
('design', 4, FALSE, 4),
('dev_team', 5, FALSE, 5),
('club_admins', 5, TRUE, 5),
('book_club', 6, FALSE, 6),
('sports', 7, TRUE, 15),
('design', 8, TRUE, 8),
('club_admins', 9, FALSE, 9),
('interns', 10, FALSE, 10),
('interns', 11, TRUE, 11),
('hr', 12, FALSE, 12);

-- q0) fetch all the usernames from the database
SELECT username FROM users;


-- q1) Fetch the detail corresponding to the entered username and password (login check)
SELECT username,pswd
FROM users;


-- q2) Fetch the question number and the answer for a specific user (by user_id or username)
-- RECHECK REQ AS BACNEND NEEDS TO SUPPLY USER ID , FOR NOW USER ID KEPT TO 1
SELECT question_id, answers
FROM users
WHERE user_id = 1;


-- q3) Update master password for a user
-- require users paswrd and his id(backend work) 
UPDATE users
SET pswd = new_hashed_password
WHERE user_id = user_id;


-- q4) Display recently added passwords for the user (ordered by datetime_added)
SELECT *
FROM passwords
WHERE user_id = 1
ORDER BY datetime_added DESC
LIMIT 10;


-- q5) display application account name for the user (password vault) and fetch the total number of accounts
SELECT application_name, account_user_name, datetime_added
FROM passwords
WHERE user_id = 1
ORDER BY application_name;

-- need to specify application name and userid from the backend 
SELECT application_name,COUNT(*) AS total_accounts
FROM passwords
WHERE user_id = 1 group by application_name;


-- q6) display the details(everything about the pswd) of all the accounts for the current application/web service
-- change user_id and application name from the backend
SELECT *
FROM passwords
WHERE user_id = 1
AND application_name = application_name;


-- q7) Delete the password for a particular account
-- need password_id from backend 
DELETE FROM passwords
WHERE password_id = 1;

select * from passwords;
-- q7) Update the password for a particular account (rotate year1..year5)
UPDATE passwords
SET year5 = year4,
year4 = year3,
year3 = year2,
year2 = year1,
year1 = "alice2025",
application_password = "alice2026",
pswd_strength = 50,
datetime_added = CURRENT_TIMESTAMP
WHERE user_id = 1
AND application_name = "Gmail"
AND account_user_name = "alice123";


-- q8) insert/add password for the user
-- q10) display all the passwords that have been shared with me by the admin of that particular group (for non-admin members)
SELECT DISTINCT p.*
FROM group_members gm_user
JOIN group_members gm_admin
ON gm_user.group_name = gm_admin.group_name
JOIN passwords p
ON gm_admin.password_id = p.password_id
WHERE gm_user.user_id = user_id
AND gm_user.admin_status = FALSE
AND gm_admin.admin_status = TRUE
AND gm_admin.password_id IS NOT NULL;


-- q11) display all the details of the members with the password shared with them (for group admin)
SELECT u.user_id, u.username, u.question_id, u.answers, gm.admin_status, gm.password_id
FROM group_members gm
JOIN users u ON gm.user_id = u.user_id
WHERE gm.group_name = group_name
AND gm.password_id = password_id;


-- q11 (b) Add/delete a password to be shared with some of the members of a particular group
-- Share (assign a password to specific members already in the group)
UPDATE group_members
SET password_id = password_id
WHERE group_name = group_name
AND user_id IN (user_id_1, user_id_2);


-- Unshare (remove sharing)
UPDATE group_members
SET password_id = NULL
WHERE group_name = group_name
AND user_id IN (user_id_1, user_id_2);


-- q12) fetch total no. of passwords that have been stored by a user
SELECT COUNT(*) AS total_passwords
FROM passwords
WHERE user_id = user_id;


-- q13) fetch the no. of passwords which have strength <= some no. (for a user)
SELECT COUNT(*) AS weak_password_count
FROM passwords
WHERE user_id = user_id
AND pswd_strength <= threshold;


-- q14) fetch the average of all the passwords strength (for a user)
SELECT AVG(pswd_strength) AS avg_strength
FROM passwords
WHERE user_id = user_id;


-- q15) fetch the count of the reused passwords
-- A) number of distinct password values that are reused (>1 account)
SELECT COUNT(*) AS distinct_reused_passwords
FROM (
SELECT application_password
FROM passwords
WHERE user_id = user_id
GROUP BY application_password
HAVING COUNT(*) > 1
) t;