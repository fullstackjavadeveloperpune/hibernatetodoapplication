package com.fullstack.entity;

import java.util.Date;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name = "TASK")
public class Task {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int taskId;

	private String taskName;

	private String taskDescription;

	private Date taskTargetDate;

	public Task() {
		// TODO Auto-generated constructor stub
	}

	public Task(String taskName, String taskDescription, Date taskTargetDate) {
		super();
		this.taskName = taskName;
		this.taskDescription = taskDescription;
		this.taskTargetDate = taskTargetDate;
	}

	public int getTaskId() {
		return taskId;
	}

	public void setTaskId(int taskId) {
		this.taskId = taskId;
	}

	public String getTaskName() {
		return taskName;
	}

	public void setTaskName(String taskName) {
		this.taskName = taskName;
	}

	public String getTaskDescription() {
		return taskDescription;
	}

	public void setTaskDescription(String taskDescription) {
		this.taskDescription = taskDescription;
	}

	public Date getTaskTargetDate() {
		return taskTargetDate;
	}

	public void setTaskTargetDate(Date taskTargetDate) {
		this.taskTargetDate = taskTargetDate;
	}

	@Override
	public String toString() {
		return "Task [taskId=" + taskId + ", taskName=" + taskName + ", taskDescription=" + taskDescription
				+ ", taskTargetDate=" + taskTargetDate + "]";
	}

}
