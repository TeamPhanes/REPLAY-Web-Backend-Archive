CREATE TABLE IF NOT EXISTS users
(
    id              BIGSERIAL PRIMARY KEY,
    nickname        VARCHAR(32) UNIQUE,
    email           VARCHAR(50),
    gender          VARCHAR(2),
    profile_image   VARCHAR(200),
    profile_comment VARCHAR(255),
    social_id       VARCHAR(100),
    social_type     VARCHAR(10),
    email_mark      BOOLEAN,
    gender_mark     BOOLEAN,
    created_at      TIMESTAMP,
    updated_at      TIMESTAMP
);

CREATE TABLE IF NOT EXISTS refresh_token
(
    id          BIGSERIAL PRIMARY KEY,
    expire_date TIMESTAMP,
    user_id     BIGINT REFERENCES users (id),
    token       VARCHAR(40)
);

CREATE TABLE IF NOT EXISTS theme
(
    id       BIGSERIAL PRIMARY KEY,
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
    id       BIGSERIAL PRIMARY KEY,
    theme_id BIGINT REFERENCES theme (id),
    name     VARCHAR(8)
);

CREATE TABLE IF NOT EXISTS theme_content
(
    id         BIGSERIAL PRIMARY KEY,
    theme_id   BIGINT UNIQUE REFERENCES theme (id),
    image      VARCHAR(200),
    story      TEXT,
    min_player INT,
    max_player INT
);

CREATE TABLE IF NOT EXISTS theme_like
(
    id         BIGSERIAL PRIMARY KEY,
    theme_id   BIGINT REFERENCES theme (id),
    user_id    BIGINT REFERENCES users (id),
    created_at TIMESTAMP,
    CONSTRAINT uq_theme_like UNIQUE (theme_id, user_id)
);

CREATE TABLE IF NOT EXISTS theme_visit
(
    id         BIGSERIAL PRIMARY KEY,
    theme_id   BIGINT REFERENCES theme (id),
    user_id    BIGINT REFERENCES users (id),
    created_at TIMESTAMP,
    CONSTRAINT uq_theme_visit UNIQUE (theme_id, user_id)
);

CREATE TABLE IF NOT EXISTS review
(
    id               BIGSERIAL PRIMARY KEY,
    theme_id         BIGINT REFERENCES theme (id),
    user_id          BIGINT REFERENCES users (id),
    content          VARCHAR(255),
    image            VARCHAR(255),
    score            double precision,
    number_of_player INT,
    hint             INT,
    success          BOOLEAN,
    level_review     VARCHAR(6),
    story_review     VARCHAR(6),
    theme_review     VARCHAR(6),
    created_at       TIMESTAMP,
    updated_at       TIMESTAMP,
    CONSTRAINT uq_review UNIQUE (theme_id, user_id)
);

CREATE TABLE IF NOT EXISTS review_like
(
    id        BIGSERIAL PRIMARY KEY,
    review_id BIGINT REFERENCES review (id),
    user_id   BIGINT REFERENCES users (id),
    CONSTRAINT uq_review_like UNIQUE (review_id, user_id)
);

CREATE TABLE IF NOT EXISTS gathering
(
    id                 BIGSERIAL PRIMARY KEY,
    theme_id           BIGINT REFERENCES theme (id),
    name               VARCHAR(20) NOT NULL,
    capacity           INT         NOT NULL,
    date_time          TIMESTAMP   NOT NULL,
    image              VARCHAR(200),
    registration_start TIMESTAMP   NOT NULL,
    registration_end   TIMESTAMP   NOT NULL,
    created_at         TIMESTAMP,
    updated_at         TIMESTAMP
);

CREATE TABLE IF NOT EXISTS gathering_content
(
    id            BIGSERIAL PRIMARY KEY,
    gathering_id  BIGINT REFERENCES gathering (id),
    content       VARCHAR(255) DEFAULT '모임 소개글입니다',
    price         BIGINT,
    is_individual BOOLEAN,
    image         VARCHAR(200)
);

CREATE TABLE IF NOT EXISTS gathering_member
(
    id           BIGSERIAL PRIMARY KEY,
    gathering_id BIGINT REFERENCES gathering (id),
    user_id      BIGINT REFERENCES users (id),
    role         VARCHAR(10),
    created_at   TIMESTAMP,
    CONSTRAINT uq_gathering_member UNIQUE (gathering_id, user_id)
);

CREATE TABLE IF NOT EXISTS gathering_like
(
    id           BIGSERIAL PRIMARY KEY,
    gathering_id BIGINT REFERENCES gathering (id),
    user_id      BIGINT REFERENCES users (id),
    created_at   TIMESTAMP,
    CONSTRAINT uq_gathering_like UNIQUE (gathering_id, user_id)
);

CREATE TABLE IF NOT EXISTS gathering_comment
(
    id           BIGSERIAL PRIMARY KEY,
    gathering_id BIGINT REFERENCES gathering (id),
    user_id      BIGINT REFERENCES users (id),
    content      VARCHAR(255),
    parent_id    BIGINT,
    created_at   TIMESTAMP,
    updated_at   TIMESTAMP
);
