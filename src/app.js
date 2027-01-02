const express = require('express');
const tasksRouter = require('./routes/tasks.routes');
const notFound = require('./middleware/notFound');
const errorHandler = require('./middleware/errorHandler');

const app = express();

app.use(express.json());

app.use('/tasks',tasksRouter);
app.use(errorHandler);
app.use(notFound);



module.exports = app;