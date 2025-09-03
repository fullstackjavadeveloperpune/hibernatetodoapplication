package com.fullstack.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import com.fullstack.entity.Task;

public class TaskDaoImpl implements ITaskDao {

	private SessionFactory factory = new Configuration().configure().buildSessionFactory();

	@Override
	public void addTask(Task task) {
		// TODO Auto-generated method stub
		Session session = factory.openSession();

		Transaction transaction = session.beginTransaction();

		session.save(task);

		transaction.commit();
	}

	@Override
	public List<Task> showAllTasks() {
		// TODO Auto-generated method stub

		Session session = factory.openSession();
		return session.createQuery("from Task").list();
	}

}
