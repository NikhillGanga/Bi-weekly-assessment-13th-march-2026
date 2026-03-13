package com.bank.dao;

import java.util.List;

import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;
import org.hibernate.Session;

import com.bank.model.Bank;
import com.bank.model.History;
import com.bank.util.HibernateUtil;


public class BankDaoImpl implements BankDao {

	@Override
	public Bank validateUser(String username, String password) {
		Session session = HibernateUtil.getSessionFactory().openSession();

		Bank user = session.createQuery("from Bank where username = :username and password = :password", Bank.class)
				.setParameter("username", username).setParameter("password", password).uniqueResult();

		session.close();

		return user;
	}

	@Override
	public List<Bank> getAllUsers() {
		Session session = HibernateUtil.getSessionFactory().openSession();

		List<Bank> users = session.createQuery("from Bank", Bank.class).list();

		session.close();

		return users;
	}

	@Override
	public Bank addUser(Bank bank) {
		Session session = HibernateUtil.getSessionFactory().openSession();
		session.beginTransaction();

		session.save(bank);

		session.getTransaction().commit();
		session.close();

		return bank;
	}

	@Override
	public void updateUser(Bank bank) {
		Session session = HibernateUtil.getSessionFactory().openSession();
		session.beginTransaction();
		session.update(bank);
		session.getTransaction().commit();
		session.close();

	}

	@Override
	public Bank getBankById(int id) {
		 Session session = HibernateUtil.getSessionFactory().openSession();
	        Bank bank = session.get(Bank.class, id);
	        session.close();
	        return bank;
	}
	 @Override
	    public void addHistory(History history) {
	        Session session = HibernateUtil.getSessionFactory().openSession();
	        session.beginTransaction();

			session.save(history);

			session.getTransaction().commit();
			session.close();
}

	 @Override
	 public List<History> getHistoryByBankId(int bankId) {

		    Session session = HibernateUtil.getSessionFactory().openSession();

		    Query<History> query = session.createQuery(
		            "from History h where h.bank.id = :bankId", History.class);

		    query.setParameter("bankId", bankId);

		    List<History> history = query.list();

		    System.out.println("History size: " + history.size());

		    session.close();

		    return history;
		}
}