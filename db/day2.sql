-- Exercise 1
--A
SELECT title, due_date FROM tasks;

--B
SELECT * FROM tasks WHERE status = 'todo';

--C
SELECT * FROM tasks WHERE priority = 1 ORDER BY due_date ASC;

--D
SELECT * FROM tasks WHERE due_date IS NULL;

--E
SELECT * FROM tasks WHERE title ILIKE '%lunch%';


--Exercise 2
INSERT INTO users (name, email) VALUES ('user3','user3@example.com') RETURNING *;

INSERT INTO tasks (title,priority,due_date,user_id) VALUES
    ('Shopping',1,'2026-12-30',4),
    ('Watching movie',1,NULL,4),
    ('Paying rent',3,'2026-12-31',4) RETURNING *;


--Exercise 3

--A
SELECT * FROM tasks WHERE title ILIKE '%README%';
UPDATE tasks SET status = 'doing' WHERE title ILIKE '%README%' RETURNING *;

--B
SELECT * FROM tasks WHERE status = 'todo' AND priority = 3;
UPDATE tasks SET priority = 2 WHERE status = 'todo' AND priority = 3 RETURNING *;

--C
SELECT * FROM tasks WHERE status = 'done';
DELETE FROM tasks WHERE status = 'done' RETURNING *;


--Exercise 4
SELECT id,title,status,priority,due_date FROM tasks 
WHERE status <> 'done'
AND due_date <= CURRENT_DATE
ORDER BY priority ASC, due_date ASC
LIMIT 5;


--Exercise 5
SELECT * FROM tasks ORDER BY id;
SELECT * FROM tasks WHERE id = $1;      --for /tasks/:id
SELECT * FROM tasks WHERE status = $1;  --for /tasks?status=todo
INSERT INTO tasks (title,priority,user_id) VALUES ($1,$2,$3) RETURNING *;   --post /tasks
UPDATE tasks SET status = $1 WHERE id = $2 RETURNING *;  -- patch /tasks/:id
DELETE FROM tasks WHERE id = $1 RETURNING *;



