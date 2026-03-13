package com.bank.service;

import java.util.List;

import com.bank.model.Bank;
import com.bank.model.History;

public interface BankService {

	Bank validateUserService(String username, String password);
	Bank addUserService(Bank bank);
	List<Bank> getAllUsersService();
	void updateUserService(Bank user);
	Bank getBankByIdService(int id);
	void addHistoryService(History history);
	List<History> getHistoryByBankIdService(int bankId);
}
