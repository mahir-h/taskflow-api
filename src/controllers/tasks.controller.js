const tasksService = require('../services/tasks.service');

// helper: is the id in the URL a real number?
function badId(id) {
  return Number.isNaN(Number(id));
}

async function listTasks(req, res, next) {
  try {
    const tasks = await tasksService.getTasks({ status: req.query.status });
    res.status(200).json(tasks);
  } catch (err) {
    next(err);
  }
}

async function getTask(req, res, next) {
  try {
    if (badId(req.params.id)) return res.status(400).json({ error: 'Id must be a number' });

    const task = await tasksService.getTask(req.params.id);
    if (!task) return res.status(404).json({ error: 'Task not found' });

    res.status(200).json(task);
  } catch (err) {
    next(err);
  }
}

async function createTask(req, res, next) {
  try {
    const { title, projectId } = req.body;
    if (!title || !projectId) {
      return res.status(400).json({ error: 'title and projectId are required' });
    }

    const task = await tasksService.createTask(req.body);
    res.status(201).json(task);
  } catch (err) {
    if (err.code === 'P2003') {
      return res.status(400).json({ error: 'Project does not exist' });
    }
    next(err);
  }
}

async function updateTask(req, res, next) {
  try {
    if (badId(req.params.id)) return res.status(400).json({ error: 'Id must be a number' });

    const task = await tasksService.updateTask(req.params.id, req.body);
    if (!task) return res.status(404).json({ error: 'Task not found' });

    res.status(200).json(task);
  } catch (err) {
    next(err);
  }
}

async function deleteTask(req, res, next) {
  try {
    if (badId(req.params.id)) return res.status(400).json({ error: 'Id must be a number' });

    const task = await tasksService.deleteTask(req.params.id);
    if (!task) return res.status(404).json({ error: 'Task not found' });

    res.status(204).send();
  } catch (err) {
    next(err);
  }
}

module.exports = { listTasks, getTask, createTask, updateTask, deleteTask };