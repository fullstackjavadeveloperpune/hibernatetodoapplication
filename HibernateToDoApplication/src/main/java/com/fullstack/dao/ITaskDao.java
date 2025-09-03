package com.fullstack.dao;

import java.util.List;

import com.fullstack.entity.Task;

public interface ITaskDao {
	
	void addTask(Task task);
	
	List<Task> showAllTasks();

}
