const HttpError = require('../utils/HttpError.js');
const STATUSES = ['todo','in_progress','done'];
const PRIORITIES = ['low','medium','high'];
let tasks = [];
let nextId = 1;

function list({status,projectId} = {}){
    let result = tasks;
    if(status) result = result.filter(t => t.status === status);
    if(projectId)result = result.filter(t => t.projectId === Number(projectId));
    return result;
}

function getById(id){
    const task = tasks.find(t=> t.id === Number(id));
    if(!task) throw new HttpError(404, `Task ${id} not found`);
    return task;
}

function validate(data,partial = false){
    if(!data || typeof data !== 'object'){
        throw new HttpError(400, 'Request body must be JSON');
    }

    if(!partial || data.title !== undefined){
        if(typeof data.title !== 'string' || data.title.trim()=== ''){
            throw new HttpError(400, 'title is required');
        }   
    }
    if (data.status !== undefined && !STATUSES.includes(data.status)){
        throw new HttpError(400, `status must be one of ${STATUSES.join(', ')}`);
    }

    //check for priority using PRIORITIES
    if(data.priority !== undefined && !PRIORITIES.includes(data.priority)){
        throw new HttpError(400, `priority must be one of ${PRIORITIES.join(', ')}`);
    }

    if(data.dueDate !== undefined && data.dueDate !== null && isNaN(Date.parse(data.dueDate))){
        throw new HttpError(400,'dueDate must be a valid date, eg. 2026-12-12');
    }
}

function create(data){
    validate(data);
    const task = {id: nextId++, title: data.title.trim(), status: data.status ||
                'todo', priority: data.priority || 'medium', dueDate: data.dueDate ||
                null, projectId: data.projectId != null ? Number(data.projectId) : null
    };
    tasks.push(task);
    return task;
}

function update(id,data){
    validate(data,true);
    const task = getById(id);
    const {id: _ignored, ...changes} = data;
    if(changes.title !== undefined) changes.title = changes.title.trim();

    Object.assign(task,changes);
    return task;
}

function remove(id){
    getById(id);
    tasks = tasks.filter(t => t.id !== Number(id));
}

module.exports = {list,getById,create,update,remove};