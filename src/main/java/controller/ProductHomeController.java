package controller;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

import entity.Product;
import service.ProductService;

@Controller
public class ProductHomeController {

	@Autowired
	private ProductService productService;

	@RequestMapping("/")
	public String indexPage() {
		return "index";
	}

	@RequestMapping("/register")
	public String registerPage() {
		return "register";
	}

	@RequestMapping("/login")
	public String loginPage() {
		return "login";
	}

	@RequestMapping("/home")
	public String homePage(HttpSession session) {
		if (session.getAttribute("user") == null) {
			return "redirect:/login";
		}
		return "home";
	}

	@RequestMapping("/addProduct")
	public String addProductPage(HttpSession session) {
		if (session.getAttribute("user") == null) {
			return "redirect:/login";
		}
		return "addProduct";
	}

	@RequestMapping("/saveProduct")
	public String saveProduct(@ModelAttribute Product product) {
		productService.saveProduct(product);
		return "redirect:/home";
	}

	@RequestMapping("/logout")
	public String logout(HttpSession session) {

		session.invalidate(); // destroy session
		return "redirect:/login"; // go to login page
	}

	@RequestMapping("/viewProducts")
	public String viewProducts(Model model, HttpSession session) {
		if (session.getAttribute("user") == null) {
			return "redirect:/login";
		}
		model.addAttribute("products", productService.getAllProducts());
		return "viewProducts";
	}

	@RequestMapping("/editProduct")
	public String editProduct(int id, Model model, HttpSession session) {

	    if (session.getAttribute("user") == null) {
	        return "redirect:/login";
	    }

	    Product product = productService.getProductById(id);
	    model.addAttribute("product", product);

	    return "editProduct";
	}

	@RequestMapping("/updateProduct")
	public String updateProduct(@ModelAttribute Product product) {

	    productService.updateProduct(product);
	    return "redirect:/viewProducts";
	}

	@RequestMapping("/deleteProduct")
	public String deleteProduct(int id, HttpSession session) {

	    if (session.getAttribute("user") == null) {
	        return "redirect:/login";
	    }

	    productService.deleteProduct(id);
	    return "redirect:/viewProducts";
	}

	
}
