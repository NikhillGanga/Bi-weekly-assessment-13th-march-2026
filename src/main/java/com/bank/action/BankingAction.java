package com.bank.action;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.apache.struts2.ServletActionContext;

import com.bank.model.Bank;
import com.bank.model.History;
import com.bank.service.BankService;
import com.bank.service.BankServiceImpl;
import com.opensymphony.xwork2.ActionSupport;
import com.opensymphony.xwork2.ModelDriven;

public class BankingAction extends ActionSupport implements ModelDriven<Bank> {

	private Bank bank = new Bank();

	private BankService bankService = new BankServiceImpl();

	private double amount;
	private List<Bank> banks;
	private String message;
	private int bankId;
	private List<History> history;

	public String execute() {

		Bank bank1 = bankService.validateUserService(bank.getUsername(), bank.getPassword());

		if (bank1 != null) {

			bank.setId(bank1.getId());
			bank.setUsername(bank1.getUsername());
			bank.setEmail(bank1.getEmail());
			bank.setFullName(bank1.getFullName());
			bank.setBalance(bank1.getBalance());
			bank.setRole(bank1.getRole());

			HttpSession session = ServletActionContext.getRequest().getSession();
			session.setAttribute("loggedInUser", bank1);

			message = "Login Successful";
			return SUCCESS;
		}

		message = "Invalid Username or Password";
		return ERROR;
	}

	public String addUser() {

		bankService.addUserService(bank);
		message = "User Added Successfully";
		return SUCCESS;
	}

	public String getUser() {

		banks = bankService.getAllUsersService();
		message = "User List Retrieved";
		return SUCCESS;
	}

	public String deposit() {
		int bankId = bank.getId();

		if (bankId <= 0) {
			message = "Invalid account ID";
			return ERROR;
		}
		if (amount <= 0) {
			message = "Deposit amount must be greater than zero";
			return ERROR;
		}

		Bank dbBank = bankService.getBankByIdService(bankId);
		if (dbBank == null) {
			message = "Account not found";
			return ERROR;
		}

		dbBank.setBalance(dbBank.getBalance() + amount);
		bankService.updateUserService(dbBank);

		History history = new History();
		history.setBank(dbBank);
		history.setTransactionType("DEPOSIT");
		history.setAmount(amount);
		history.setAccountNumber(String.valueOf(dbBank.getId()));
		bankService.addHistoryService(history);

		bank = dbBank;
		message = "Deposit Successful. New Balance: " + bank.getBalance();
		return SUCCESS;
	}

	public String withdraw() {
		int bankId = bank.getId();

		if (bankId <= 0) {
			message = "Invalid account ID";
			return ERROR;
		}
		if (amount <= 0) {
			message = "Withdrawal amount must be greater than zero";
			return ERROR;
		}

		Bank dbBank = bankService.getBankByIdService(bankId);
		if (dbBank == null) {
			message = "Account not found";
			return ERROR;
		}

		if (dbBank.getBalance() >= amount) {
			dbBank.setBalance(dbBank.getBalance() - amount);
			bankService.updateUserService(dbBank);

			History history = new History();
			history.setBank(dbBank);
			history.setTransactionType("WITHDRAW");
			history.setAmount(amount);
			history.setAccountNumber(String.valueOf(dbBank.getId()));
			bankService.addHistoryService(history);

			bank = dbBank;
			message = "Withdraw Successful. New Balance: " + bank.getBalance();
			return SUCCESS;
		} else {
			message = "Insufficient Balance. Available: " + dbBank.getBalance();
			return ERROR;
		}
	}

	public String getHistoryList() {

		System.out.println("=== History API called ===");

		history = bankService.getHistoryByBankIdService(bankId);

		System.out.println("History result: " + history);

		return SUCCESS;
	}

	public String getDetails() {

		System.out.println("=== Details API called ===");

		Bank bank1 = bankService.getBankByIdService(bankId);

		if (bank1 == null) {
			message = "Account not found";
			return ERROR;
		}

		bank.setId(bank1.getId());
		bank.setUsername(bank1.getUsername());
		bank.setEmail(bank1.getEmail());
		bank.setFullName(bank1.getFullName());
		bank.setBalance(bank1.getBalance());
		bank.setRole(bank1.getRole());

		System.out.println("Details found: " + bank1.getUsername());

		message = "Account Details Retrieved";
		return SUCCESS;
	}

	public void validateExecute() {
		if (bank.getUsername() == null || bank.getUsername().trim().isEmpty()) {
			addFieldError("username", "Username is required");
		}
		if (bank.getPassword() == null || bank.getPassword().trim().isEmpty()) {
			addFieldError("password", "Password is required");
		}
	}

	public void validateAddUser() {
		if (bank.getUsername() == null || bank.getUsername().trim().isEmpty()) {
			addFieldError("username", "Username is required");
		}
		if (bank.getPassword() == null || bank.getPassword().trim().isEmpty()) {
			addFieldError("password", "Password is required");
		}
		if (bank.getEmail() == null || bank.getEmail().trim().isEmpty()) {
			addFieldError("email", "Email is required");
		}
		if (bank.getFullName() == null || bank.getFullName().trim().isEmpty()) {
			addFieldError("fullName", "Full name is required");
		}
	}

	public void validateDeposit() {
		if (bank.getId() <= 0) {
			addFieldError("id", "Invalid Account ID");
		}
		if (amount <= 0) {
			addFieldError("amount", "Deposit amount must be greater than zero");
		}
	}

	public void validateWithdraw() {
		if (bank.getId() <= 0) {
			addFieldError("id", "Invalid Account ID");
		}
		if (amount <= 0) {
			addFieldError("amount", "Withdrawal amount must be greater than zero");
		}
	}

	public void validateGetHistoryList() {
	}

	public void validateGetDetails() {
	}

	public void validateGetUser() {
	}

	@Override
	public Bank getModel() {
		return bank;
	}

	public List<Bank> getBanks() {
		return banks;
	}

	public double getAmount() {
		return amount;
	}

	public String getMessage() {
		return message;
	}

	public void setAmount(double amount) {
		this.amount = amount;
	}

	public void setBankId(int bankId) {
		this.bankId = bankId;
	}

	public List<History> getHistory() {
		return history;
	}

}