package service;

import entity.User;

public interface UserService {

	User login(String email, String password);

	int register(User user);
}
