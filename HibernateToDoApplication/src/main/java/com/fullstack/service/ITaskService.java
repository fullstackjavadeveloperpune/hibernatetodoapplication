package com.fullstack.service;

import java.util.List;

import com.fullstack.entity.Task;

public interface ITaskService {

	void addTask(Task task);

	List<Task> showAllTasks();

}
