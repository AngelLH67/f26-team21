
package com.studymatch.backend_api.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.studymatch.backend_api.entity.Admin;
import com.studymatch.backend_api.service.AdminService;

import jakarta.servlet.http.HttpSession;

@Controller
public class AdminAuthController {

    private final AdminService adminService;

    public AdminAuthController(AdminService adminService) {
        this.adminService = adminService;
    }

    @PostMapping("/admin/login")
    public String adminLogin(
            @RequestParam String email,
            @RequestParam String password,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Admin admin = adminService.getAdminByEmail(email).orElse(null);

        if (admin != null && password.equals(admin.getPassword())) {

            session.setAttribute("loggedInAdmin", admin.getId());

            return "redirect:/admin";
        }

        redirectAttributes.addFlashAttribute(
                "error", "Invalid email or password.");

        return "redirect:/login";
    }

    @PostMapping("/admin/logout")
    public String adminLogout(HttpSession session) {

        session.invalidate();

        return "redirect:/login";
    }

}
