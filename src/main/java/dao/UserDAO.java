package dao;

import entity.User;

public interface UserDAO {

    User login(String email, String password);

	int register(User user);

}
