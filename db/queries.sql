-- Exercise 1: Catch up with SQL basics- read,write,update and delete

SELECT * FROM tasks ORDER BY due_date ASC;

SELECT * FROM tasks WHERE status = 'todo';

UPDATE tasks SET status = 'doing' WHERE 
id = (SELECT id FROM tasks WHERE title = 'Pick colour palette') RETURNING *; 

SELECT COUNT(*) FROM tasks;


-- Exercise 2: Inner JOIN- list every task with its project name

SELECT t.title, t.status, p.name AS project
FROM tasks t
JOIN projects p ON p.id = t.project_id 
WHERE p.name = 'Website redesign';


-- Exercise 3: LEFT JOIN- List tasks with assignee name using left join,join.Note the difference in results

SELECT t.title, t.status, u.name AS assigned
FROM tasks t
LEFT JOIN users u ON u.id = t.assignee_id
ORDER BY u.name ;
-- with inner JOIN the task with no matching user/id, gets dropped. with JOIN, the task gets kept and the user column gets filled with NULL.


-- Exercise 4: Count tasks per projects

SELECT p.name, COUNT(t.id) AS task_count
FROM projects p
LEFT JOIN tasks t ON t.project_id = p.id
GROUP BY (p.id, p.name)
ORDER BY task_count DESC;


-- Exercise 5: Many to Many relationship: project members
-- created a  join table in schema.sql and inserted members to projects

INSERT INTO project_members (project_id, user_id) VALUES (1,2);

SELECT p.name AS project, pm.role 
FROM project_members pm 
JOIN projects p ON p.id = pm.project_id
JOIN users u ON u.id = pm.user_id
WHERE u.email = 'ben@example.com';

SELECT p.name AS project, STRING_AGG(u.name, ', ') AS members
FROM projects p
LEFT JOIN project_members pm ON pm.project_id = p.id
LEFT JOIN users u ON u.id = pm.user_id
GROUP BY p.id, p.name;
