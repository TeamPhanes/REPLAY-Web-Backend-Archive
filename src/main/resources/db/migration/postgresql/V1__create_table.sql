CREATE TABLE IF NOT EXISTS users
(
    id              BIGINT AUTO_INCREMENT PRIMARY KEY,
    nickname        VARCHAR(32) UNIQUE,
    email           VARCHAR(50),
    gender          VARCHAR(2),
    profile_image   VARCHAR(200),
    profile_comment VARCHAR(255),
    social_id       VARCHAR(100),
    social_type     VARCHAR(10),
    email_mark      TINYINT(1),
    gender_mark     TINYINT(1),
    created_at      DATETIME,
    updated_at      DATETIME
);

CREATE TABLE IF NOT EXISTS refresh_token
(
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    expire_date DATETIME,
    user_id     BIGINT,
    token       VARCHAR(40),
    FOREIGN KEY (user_id) REFERENCES users (id)
);

CREATE TABLE IF NOT EXISTS theme
(
    id       BIGINT AUTO_INCREMENT PRIMARY KEY,
    name     VARCHAR(20),
    image    VARCHAR(200),
    state    VARCHAR(10),
    city     VARCHAR(10),
    cafe     VARCHAR(20),
    spot     VARCHAR(20),
    address  VARCHAR(100),
    playtime INT,
    level    VARCHAR(10)
);

CREATE TABLE IF NOT EXISTS genre
(
    id       BIGINT AUTO_INCREMENT PRIMARY KEY,
    theme_id BIGINT,
    name     VARCHAR(8),
    FOREIGN KEY (theme_id) REFERENCES theme (id)
);

CREATE TABLE IF NOT EXISTS theme_content
(
    id         BIGINT AUTO_INCREMENT PRIMARY KEY,
    theme_id   BIGINT UNIQUE,
    image      VARCHAR(200),
    story      TEXT,
    min_player INT,
    max_player INT,
    FOREIGN KEY (theme_id) REFERENCES theme (id)
);

CREATE TABLE IF NOT EXISTS theme_like
(
    id         BIGINT AUTO_INCREMENT PRIMARY KEY,
    theme_id   BIGINT,
    user_id    BIGINT,
    created_at DATETIME,
    UNIQUE (theme_id, user_id),
    FOREIGN KEY (theme_id) REFERENCES theme (id),
    FOREIGN KEY (user_id) REFERENCES users (id)
);

CREATE TABLE IF NOT EXISTS theme_visit
(
    id         BIGINT AUTO_INCREMENT PRIMARY KEY,
    theme_id   BIGINT,
    user_id    BIGINT,
    created_at DATETIME,
    UNIQUE (theme_id, user_id),
    FOREIGN KEY (theme_id) REFERENCES theme (id),
    FOREIGN KEY (user_id) REFERENCES users (id)
);

CREATE TABLE IF NOT EXISTS review
(
    id               BIGINT AUTO_INCREMENT PRIMARY KEY,
    theme_id         BIGINT,
    user_id          BIGINT,
    content          VARCHAR(255),
    image            VARCHAR(255),
    score            DOUBLE,
    number_of_player INT,
    hint             INT,
    success          TINYINT(1),
    level_review     VARCHAR(6),
    story_review     VARCHAR(6),
    theme_review     VARCHAR(6),
    created_at       DATETIME,
    updated_at       DATETIME,
    UNIQUE (theme_id, user_id),
    FOREIGN KEY (theme_id) REFERENCES theme (id),
    FOREIGN KEY (user_id) REFERENCES users (id)
);

CREATE TABLE IF NOT EXISTS review_like
(
    id        BIGINT AUTO_INCREMENT PRIMARY KEY,
    review_id BIGINT,
    user_id   BIGINT,
    UNIQUE (review_id, user_id),
    FOREIGN KEY (review_id) REFERENCES review (id),
    FOREIGN KEY (user_id) REFERENCES users (id)
);

CREATE TABLE IF NOT EXISTS gathering
(
    id                 BIGINT AUTO_INCREMENT PRIMARY KEY,
    theme_id           BIGINT,
    name               VARCHAR(20) NOT NULL,
    capacity           INT         NOT NULL,
    date_time          DATETIME    NOT NULL,
    image              VARCHAR(200),
    registration_start DATETIME    NOT NULL,
    registration_end   DATETIME    NOT NULL,
    created_at         DATETIME,
    updated_at         DATETIME,
    FOREIGN KEY (theme_id) REFERENCES theme (id)
);

CREATE TABLE IF NOT EXISTS gathering_content
(
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    gathering_id  BIGINT,
    content       TEXT DEFAULT '모임 소개글입니다',
    price         BIGINT,
    is_individual TINYINT(1),
    image         VARCHAR(200),
    FOREIGN KEY (gathering_id) REFERENCES gathering (id)
);

CREATE TABLE IF NOT EXISTS gathering_member
(
    id           BIGINT AUTO_INCREMENT PRIMARY KEY,
    gathering_id BIGINT,
    user_id      BIGINT,
    role         VARCHAR(10),
    created_at   DATETIME,
    UNIQUE (gathering_id, user_id),
    FOREIGN KEY (gathering_id) REFERENCES gathering (id),
    FOREIGN KEY (user_id) REFERENCES users (id)
);

CREATE TABLE IF NOT EXISTS gathering_like
(
    id           BIGINT AUTO_INCREMENT PRIMARY KEY,
    gathering_id BIGINT,
    user_id      BIGINT,
    created_at   DATETIME,
    UNIQUE (gathering_id, user_id),
    FOREIGN KEY (gathering_id) REFERENCES gathering (id),
    FOREIGN KEY (user_id) REFERENCES users (id)
);

CREATE TABLE IF NOT EXISTS gathering_comment
(
    id           BIGINT AUTO_INCREMENT PRIMARY KEY,
    gathering_id BIGINT,
    user_id      BIGINT,
    content      VARCHAR(255),
    parent_id    BIGINT,
    created_at   DATETIME,
    updated_at   DATETIME,
    FOREIGN KEY (gathering_id) REFERENCES gathering (id),
    FOREIGN KEY (user_id) REFERENCES users (id)
);