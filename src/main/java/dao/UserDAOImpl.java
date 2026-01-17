package dao;

import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;

import entity.User;

@Repository
public class UserDAOImpl implements UserDAO {

	@Autowired
	private HibernateTemplate hibernateTemplate;

	@Override
	public User login(String email, String password) {

		return (User) hibernateTemplate.execute(session -> {

			Query<User> query = session.createQuery("FROM User p WHERE p.email = :email AND p.password = :password",
					User.class);

			query.setParameter("email", email);
			query.setParameter("password", password);

			return query.uniqueResult();
		});
	}

	@Override
	public int register(User user) {
		return (int) hibernateTemplate.save(user);
	}
}
