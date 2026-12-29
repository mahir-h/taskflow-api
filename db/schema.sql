DROP TABLE IF EXISTS project_members, tasks, projects, users CASCADE;

CREATE TABLE users(
    id          SERIAL PRIMARY KEY,
    name        TEXT NOT NULL,
    email       TEXT NOT NULL UNIQUE
);

CREATE TABLE projects(
    id          SERIAL PRIMARY KEY,    
    name        TEXT NOT NULL,
    owner_id    INTEGER NOT NULL REFERENCES users(id)
);

CREATE TABLE tasks(
    id          SERIAL PRIMARY KEY,
    project_id  INTEGER NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    assignee_id INTEGER REFERENCES users(id),
    title       TEXT NOT NULL,
    status      TEXT NOT NULL DEFAULT 'todo',
    due_date    DATE
);

CREATE TABLE project_members(
    project_id  INTEGER REFERENCES projects(id) ON DELETE CASCADE,
    user_id     INTEGER REFERENCES users(id) ON DELETE CASCADE,
    role        TEXT NOT NULL DEFAULT 'member',
    PRIMARY KEY (project_id, user_id)
);


INSERT INTO users (name,email) VALUES 
('Aroha', 'aroha@example.com'), ('Ben','ben@example.com'),('Chen','chen@example.com');

INSERT INTO projects (name,owner_id) VALUES
('Website redesign',1),('Mobile app',2),('Budget tracker',1);

INSERT INTO tasks (project_id, assignee_id, title, status, due_date) VALUES 
(1, 2, 'Draft homepage copy', 'doing', '2026-12-12'),
(1, NULL, 'Pick colour palette', 'todo', '2026-12-15'),
(2, 3, 'Set up login screen', 'todo', '2026-12-18'),
(2, 2, 'Write API spec', 'done', '2026-12-05'),
(1 ,1, 'Review wireframes', 'done', '2026-12-02');

INSERT INTO project_members(project_id, user_id, role) VALUES
(1,1,'owner'),
(3,1,'owner'),
(1,2,'member'),
(2,2,'owner'),
(2,3,'member');
