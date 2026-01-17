package service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import dao.UserDAO;
import entity.User;

@Service
@Transactional
public class UserServiceImpl implements UserService {

	@Autowired
	private UserDAO userDAO;

	@Override
	public User login(String email, String password) {

		return userDAO.login(email, password);
	}

	@Override
	public int register(User user) {

		try {
            userDAO.register(user);
            return 1;   // success
        } catch (Exception e) {
            return 0;   // duplicate email
        }
	}

}
