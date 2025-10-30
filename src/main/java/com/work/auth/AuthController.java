package com.work.auth;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class AuthController {

	@GetMapping("/auth/login")
	public String loginView() {
		return "login";
	}
	
	@GetMapping("/auth/join")
	public String joinView() {
		return "join";
	}
	
	@GetMapping("/logout")
	@ResponseBody
	public String logout() {
		return "";
	}
	
}
