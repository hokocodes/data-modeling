create database social_media;

use social_media;

create table users (
	user_id int auto_increment not null,
    username varchar(20) not null,
    role varchar(20),
    created_at time not null,
    primary key (user_id)
);

create table posts (
	post_id int auto_increment not null,
    title varchar(20) not null,
    body text not null,
    user_id int not null,
    foreign key (user_id) references users(user_id), -- one to many relationship
    status varchar(20) not null,
    created_at timestamp not null,
    primary key (post_id)
);

create table follows (
	following_user_id int not null,
    foreign key (following_user_id) references users(user_id), -- many to many relationship
    followed_user_id int not null,
    foreign key (followed_user_id) references users(user_id) -- many to many relationship
);

INSERT INTO users (username, role, created_at) VALUES
('alex_g', 'admin', '08:30:00'),
('sam_tech', 'editor', '09:15:00'),
('jordan_p', 'user', '10:05:00'),
('casey_dev', 'user', '11:20:00'),
('morgan_s', 'moderator', '12:45:00'),
('taylor_v', 'user', '13:10:00'),
('riley_k', 'user', '14:00:00'),
('quinn_b', 'editor', '14:55:00'),
('avery_z', 'user', '15:30:00'),
('skyler_m', 'user', '16:05:00'),
('dakota_r', 'user', '16:40:00'),
('charlie_d', 'moderator', '17:20:00'),
('reese_w', 'user', '18:00:00'),
('parker_j', 'user', '19:15:00'),
('finley_h', 'user', '20:05:00');

INSERT INTO posts (title, body, user_id, status, created_at) VALUES
('Hello World', 'First post on the platform!', 1, 'published', '2023-10-01 09:00:00'),
('SQL Tips', 'How to optimize your queries.', 2, 'published', '2023-10-01 10:30:00'),
('Morning Routine', 'My daily habit for success.', 3, 'published', '2023-10-02 07:45:00'),
('New Project', 'Excited to start coding today.', 4, 'draft', '2023-10-02 11:00:00'),
('Review Rules', 'Community guidelines update.', 5, 'published', '2023-10-03 14:00:00'),
('Travel Vlogs', 'Check out my latest trip!', 6, 'published', '2023-10-03 15:20:00'),
('Cooking 101', 'Best pasta recipe ever.', 7, 'published', '2023-10-04 18:30:00'),
('Edit Request', 'Looking for feedback on this.', 8, 'published', '2023-10-05 09:15:00'),
('Workout Log', 'Day 1 of the challenge.', 9, 'published', '2023-10-05 12:00:00'),
('Book List', 'Top 10 books of 2023.', 10, 'published', '2023-10-06 16:45:00'),
('Bug Report', 'System issues found in UI.', 11, 'pending', '2023-10-07 10:00:00'),
('Mod Update', 'Spam filters improved.', 12, 'published', '2023-10-08 11:30:00'),
('Winter Vibes', 'Preparing for the snow.', 13, 'published', '2023-10-09 08:00:00'),
('Gaming News', 'New console release dates.', 14, 'published', '2023-10-09 20:10:00'),
('Tech Trends', 'AI is changing everything.', 15, 'published', '2023-10-10 14:50:00');

INSERT INTO follows (following_user_id, followed_user_id) VALUES
(1, 2), (1, 3), (2, 1), (3, 4), (4, 5),
(5, 12), (6, 1), (7, 8), (8, 2), (9, 10),
(10, 15), (11, 1), (12, 5), (13, 14), (14, 1);
