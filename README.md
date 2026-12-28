# TaskFlow API (v1)

A REST API for a simple task manager, built with **Node.js** and **Express**.
You can create, read, update and delete **tasks** and filter tasks by status.

> v1 keeps all data **in memory**, so everything resets when the server restarts.

## Features

- Full CRUD for tasks
- Filter tasks by status: `GET /tasks?status=done`
- Input validation that returns clear `400` errors
- A central error handler, so every error returns JSON in the same shape
- Code split into layers: routes -> controllers -> services

## Tech stack

- Node.js (LTS)
- Express

## Getting started

```bash
git clone https://github.com/mahir-h/taskflow-api.git
cd taskflow-api
npm install
npm start
```

The server runs at **http://localhost:3000**.

## Project structure

```
src/
    app.js                              # creates the Express app, middleware and routes
    server.js                           # starts the server (app.listen)
    routes/tasks.routes.js              # maps URLs to controller functions
    controllers/tasks.controller.js     # reads the request and sends the response
    services/tasks.service.js           # business logic and the in-memory data
    middleware/errorHandler.js          # central error handler
```

## Data model

### Task

| Field         | Type      | Notes                                       |
|---------------|-----------|---------------------------------------------|
| `id`          | number    | Set by the server                           |
| `title`       | string    | Required, cannot be empty                   |
| `status`      | string    | `todo`,`doing` or `done` (default `todo`)   |
| `priority`    | string    | `low`,`medium` or `high` (default `medium`) |
| `dueDate`     | string    | Optional, `YYYY-MM-DD`                      |
| `projectId`   | number    | Optional, the project the task belongs to   |

### Tasks

| Method | URL                  | Description                  | Success |
|--------|----------------------|------------------------------|---------|
| GET    | `/tasks`             | List all tasks               | 200     |
| GET    | `/tasks?status=done` | List tasks with that status  | 200     |
| GET    | `/tasks/:id`         | Get one task                 | 200     |
| POST   | `/tasks`             | Create a task                | 201     |
| PATCH  | `/tasks/:id`         | Update some fields of a task | 200     |
| DELETE | `/tasks/:id`         | Delete a task                | 204     |
