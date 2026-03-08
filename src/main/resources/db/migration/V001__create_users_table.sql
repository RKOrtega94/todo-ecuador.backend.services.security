-- create users table
create table if not exists users
(
    id                  uuid    default gen_random_uuid(),
    username            varchar(255) not null,
    password            varchar(255) not null,
    password_expiration timestamp,
    locked              boolean default false,
    verified            boolean default false,
    primary key (id)
);

-- Indexes
create index if not exists users_username_idx on users (username);
create index if not exists users_verified_idx on users (verified);
create index if not exists users_locked_idx on users (locked);
create unique index if not exists users_username_unique_idx on users (username) where deleted_at is null;