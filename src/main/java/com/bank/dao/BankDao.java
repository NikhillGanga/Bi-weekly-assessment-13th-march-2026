package com.bank.dao;

import java.util.List;

import com.bank.model.Bank;
import com.bank.model.History;

public interface BankDao {

	Bank validateUser(String username, String password);
	Bank addUser(Bank bank);
	List<Bank> getAllUsers();
	void updateUser(Bank user);
	Bank getBankById(int id);
	void addHistory(History history);
	List<History> getHistoryByBankId(int bankId);
}
