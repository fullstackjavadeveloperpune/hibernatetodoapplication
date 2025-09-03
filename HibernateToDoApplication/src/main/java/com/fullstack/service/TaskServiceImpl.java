package com.fullstack.service;

import java.util.List;

import com.fullstack.dao.ITaskDao;
import com.fullstack.dao.TaskDaoImpl;
import com.fullstack.entity.Task;

public class TaskServiceImpl implements ITaskService {

	ITaskDao taskDao = new TaskDaoImpl();

	@Override
	public void addTask(Task task) {
		// TODO Auto-generated method stub
		taskDao.addTask(task);
	}

	@Override
	public List<Task> showAllTasks() {
		// TODO Auto-generated method stub
		return taskDao.showAllTasks();
	}

}
