package dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import entity.Product;

@Component
public class ProductDAOImpl implements ProductDAO {

	@Autowired
	private HibernateTemplate hibernateTemplate;

	@Override
	public void saveProduct(Product product) {
		hibernateTemplate.save(product);
	}

	@Override
	public List<Product> getAllProducts() {
		return hibernateTemplate.loadAll(Product.class);
	}

	@Override
	public Product getProductById(int id) {
		return hibernateTemplate.get(Product.class, id);
	}

	@Override
	public void updateProduct(Product product) {
		hibernateTemplate.update(product);
	}

	@Override
	public void deleteProduct(int id) {
		Product p = hibernateTemplate.get(Product.class, id);
		if (p != null) {
			hibernateTemplate.delete(p);
		}
	}

}
