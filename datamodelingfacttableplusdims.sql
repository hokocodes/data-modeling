-- Date Dimension
CREATE TABLE dim_date (
    date_key INT PRIMARY KEY,
    date DATE,
    year INT,
    quarter INT,
    month INT,
    day INT
);

-- Time Dimension
CREATE TABLE dim_time (
    time_key INT PRIMARY KEY,
    time TIME,
    hour INT,
    minute INT,
    second INT
);

-- User Dimension
CREATE TABLE dim_user (
    user_key INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    username VARCHAR(20),
    role VARCHAR(20),
    user_created_time TIME
);

-- Post Status Dimension
CREATE TABLE dim_post_status (
    status_key INT AUTO_INCREMENT PRIMARY KEY,
    status VARCHAR(20)
);


-- Dimension table for Date (assuming you'll also need date information)
CREATE TABLE dim_date (
    date_key INT AUTO_INCREMENT NOT NULL,
    full_date DATE NOT NULL,
    day_of_month INT NOT NULL,
    month INT NOT NULL,
    year INT NOT NULL,
    day_of_week VARCHAR(10) NOT NULL,
    is_weekend BOOLEAN NOT NULL,
    PRIMARY KEY (date_key)
);
-- Fact Table for Posts
CREATE TABLE fact_posts (
    fact_post_id INT AUTO_INCREMENT PRIMARY KEY,
    user_key INT,
    status_key INT,
    created_date_key INT,
    created_time_key INT,
    post_id INT,
    title VARCHAR(20),
    body_length INT, -- Quantitative measure (metric)
    FOREIGN KEY (user_key) REFERENCES dim_user(user_key),
    FOREIGN KEY (status_key) REFERENCES dim_post_status(status_key),
    FOREIGN KEY (created_date_key) REFERENCES dim_date(date_key),
    FOREIGN KEY (created_time_key) REFERENCES dim_time(time_key)
);

-- Bridge Table for User Follows
-- Handles the many-to-many relationship shown in the diagram
CREATE TABLE bridge_user_follow (
    follower_user_key INT,
    followed_user_key INT,
    follow_date_key INT,
    follow_time_key INT,
    PRIMARY KEY (follower_user_key, followed_user_key),
    FOREIGN KEY (follower_user_key) REFERENCES dim_user(user_key),
    FOREIGN KEY (followed_user_key) REFERENCES dim_user(user_key),
    FOREIGN KEY (follow_date_key) REFERENCES dim_date(date_key),
    FOREIGN KEY (follow_time_key) REFERENCES dim_time(time_key)
);
