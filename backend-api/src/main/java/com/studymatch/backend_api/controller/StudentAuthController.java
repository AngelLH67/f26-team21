package com.studymatch.backend_api.controller;

import org.springframework.stereotype.Controller;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.studymatch.backend_api.entity.Student;
import com.studymatch.backend_api.repository.StudentRepository;

import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.HttpServletRequest;

@Controller
public class StudentAuthController {

    private final StudentRepository studentRepository;

    static final BCryptPasswordEncoder PASSWORD_ENCODER =
            new BCryptPasswordEncoder();

    public StudentAuthController(StudentRepository studentRepository) {
        this.studentRepository = studentRepository;
    }

    @GetMapping("/signup")
    public String signup() {
        return "redirect:/student/create-profile";
    }

    @PostMapping("/student/login")
    public String studentLogin(
            @RequestParam String email,
            @RequestParam String password,
            HttpSession session,
            HttpServletRequest request,
            RedirectAttributes redirectAttributes) {

        Student student = studentRepository
                .findByEmail(email.trim())
                .orElse(null);

        if (student != null
                && student.getPassword() != null
                && password.getBytes(java.nio.charset.StandardCharsets.UTF_8).length <= 72
                && PASSWORD_ENCODER.matches(password, student.getPassword())) {

            startStudentSession(session, request, student.getId());

            return "redirect:/student/dashboard";
        }

        redirectAttributes.addFlashAttribute(
                "error", "Invalid email or password.");

        return "redirect:/login";
    }

    @PostMapping("/student/logout")
    public String studentLogout(HttpSession session) {

        session.invalidate();

        return "redirect:/login";
    }

    static void startStudentSession(
            HttpSession session,
            HttpServletRequest request,
            Long studentId) {

        request.changeSessionId();
        session.removeAttribute("loggedInAdmin");
        session.setAttribute("activeStudentId", studentId);
    }

    static Long activeStudentId(HttpSession session) {

        if (session.getAttribute("loggedInAdmin") != null) {
            return null;
        }

        return (Long) session.getAttribute("activeStudentId");
    }
}
