const service = require('../services/tasks.service');
exports.list = (req,res) => res.json(service.list(req.query));
exports.getById = (req,res) => res.json(service.getById(req.params.id));
exports.create = (req,res) => res.status(201).json(service.create(req.body));
exports.update = (req,res) => res.json(service.update(req.params.id, req.body));
exports.remove = (req,res) => {service.remove(req.params.id); res.status(204).end();};
