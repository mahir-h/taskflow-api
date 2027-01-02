const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

async function getTasks(filters = {}) {
  return prisma.task.findMany({
    where: filters.status ? { status: filters.status } : {},
    orderBy: { id: 'asc' },
  });
}

async function getTask(id) {
  return prisma.task.findUnique({
    where: { id: Number(id) },
  });
}

async function createTask(data) {
  return prisma.task.create({
    data: {
      title: data.title,
      projectId: Number(data.projectId),
      priority: data.priority,
      status: data.status,
      dueDate: data.dueDate ? new Date(data.dueDate) : undefined,
    },
  });
}

async function updateTask(id, data) {
  try {
    return await prisma.task.update({
      where: { id: Number(id) },
      data: {
        title: data.title,
        status: data.status,
        priority: data.priority,
        dueDate: data.dueDate ? new Date(data.dueDate) : undefined,
      },
    });
  } catch (err) {
    if (err.code === 'P2025') return null;
    throw err;
  }
}

async function deleteTask(id) {
  try {
    return await prisma.task.delete({
      where: { id: Number(id) },
    });
  } catch (err) {
    if (err.code === 'P2025') return null;
    throw err;
  }
}

module.exports = { getTasks, getTask, createTask, updateTask, deleteTask };