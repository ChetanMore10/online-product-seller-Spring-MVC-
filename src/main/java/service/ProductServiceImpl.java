package service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import dao.ProductDAO;
import entity.Product;

@Service
@Transactional
public class ProductServiceImpl implements ProductService {

	@Autowired
	private ProductDAO productDAO;

	@Override
	@Transactional
	public void saveProduct(Product product) {
	    productDAO.saveProduct(product);
	}

	@Override
	public List<Product> getAllProducts() {
		return productDAO.getAllProducts();
	}
	
	@Override
	public Product getProductById(int id) {
	    return productDAO.getProductById(id);
	}

	@Override
	public void updateProduct(Product product) {
	    productDAO.updateProduct(product);
	}

	@Override
	public void deleteProduct(int id) {
	    productDAO.deleteProduct(id);
	}

}
