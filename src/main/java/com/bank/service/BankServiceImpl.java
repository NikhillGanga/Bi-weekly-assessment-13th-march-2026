package com.bank.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.bank.dao.BankDao;
import com.bank.dao.BankDaoImpl;
import com.bank.model.Bank;
import com.bank.model.History;


public class BankServiceImpl implements BankService {

	@Autowired
	private BankDao bankDao=new BankDaoImpl();

	@Override
	public Bank validateUserService(String username, String password) {
		Bank user=bankDao.validateUser(username, password);
		return user;
	}

	@Override
	public Bank addUserService(Bank bank) {
		return bank=bankDao.addUser(bank); 
	}

	@Override
	public List<Bank> getAllUsersService() {
		List<Bank> bank=bankDao.getAllUsers();
		return bank;
	}

	@Override
	public void updateUserService(Bank user) {
		bankDao.updateUser(user);
		
	}

	@Override
	public Bank getBankByIdService(int id) {
		return bankDao.getBankById(id);
	}

	@Override
	public void addHistoryService(History history) {
		bankDao.addHistory(history);
		
	}

	@Override
	public List<History> getHistoryByBankIdService(int bankId) {
		return bankDao.getHistoryByBankId(bankId);
	}
	
	
}
