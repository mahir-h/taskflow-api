DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS products;

CREATE TABLE users(
    id          SERIAL PRIMARY KEY,
    name        TEXT NOT NULL,
    email       TEXT NOT NULL UNIQUE
);

CREATE TABLE tasks(
    id          SERIAL PRIMARY KEY,
    title       TEXT NOT NULL,
    status      TEXT NOT NULL DEFAULT 'todo' CHECK (status IN ('todo','doing','done')),
    priority    INTEGER NOT NULL DEFAULT '2' CHECK (priority BETWEEN 1 AND 3),
    due_date    DATE,
    user_id     INTEGER NOT NULL REFERENCES users(id)
);

CREATE TABLE products(
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,    
    name        TEXT NOT NULL,
    price       NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    in_stock    BOOLEAN NOT NULL DEFAULT true
);

INSERT INTO users (name,email) VALUES ('King', 'king@example.com'), ('Aroha','aroha@example.com');

INSERT INTO tasks (title,status,priority,due_date,user_id) VALUES 
    ('Write README',        'todo',  2, '2026-12-10', 1),
    ('Fix login bug',       'doing', 1, '2026-12-07', 1),
    ('Plan sprint',         'done',  2, '2026-12-01', 2),
    ('Update invoices',     'todo',  1, '2026-12-05', 2),
    ('Clean up old files',  'todo',  3, NULL,         1),
    ('Book team lunch',     'todo',  3, '2026-12-18', 2);

