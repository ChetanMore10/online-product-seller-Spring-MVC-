package controller;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import entity.User;
import service.UserService;

@Controller
public class UserController {

	@Autowired
	private UserService userService;

	@RequestMapping(value = "/registerUser", method = RequestMethod.POST)
	public String register(@ModelAttribute User user) {

	    int result = userService.register(user);

	    if (result == 0) {
	        return "redirect:/register?error=emailExists";
	    }
	    return "redirect:/login";
	}

	@RequestMapping(value = "/loginUser", method = RequestMethod.POST)
	public String loginUser(@ModelAttribute User user, HttpSession session) {

		User dbUser = userService.login(user.getEmail(), user.getPassword());

		if (dbUser != null) {
			session.setAttribute("user", dbUser);
			return "home";
		}
		return "index";
	}
}
