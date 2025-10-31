package com.work.auth;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/*
 * 도메인 분석 끝나고
 * Member 테이블 생성하면
 * 바뀌어질 코드들...
 */
@Controller
public class ViewController {

	@GetMapping("/")
	public String index(HttpServletRequest request) {
		Cookie[] cookies = request.getCookies();
		
		if(cookies != null) {
			String cookieName = cookies[0].getName();
			if(cookieName.startsWith("login")) {
				return "redirect:/home";
			}
		}
		
		return "redirect:/auth/login";
	}
	
	@GetMapping("/auth/login")
	public String loginView(HttpServletResponse response) {
		Cookie cookie = new Cookie("login", "success");
		cookie.setMaxAge(60 * 60 * 2);
		cookie.setPath("/");
		cookie.setSecure(true);
		cookie.setHttpOnly(true);
		response.addCookie(cookie);
		return "login";
	}
	
	@GetMapping("/auth/join")
	public String joinView() {
		return "join";
	}
	
	@GetMapping("/logout")
	public String logout(HttpServletResponse response) {
		Cookie cookie = new Cookie("login", "success");
		cookie.setMaxAge(0);
		response.addCookie(cookie);
		return "login";
	}
	
	@GetMapping("/home")
	public String home() {
		return "home";
	}
	
}
