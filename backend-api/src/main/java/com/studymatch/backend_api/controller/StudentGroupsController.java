package com.studymatch.backend_api.controller;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.time.format.DateTimeFormatter;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.studymatch.backend_api.entity.Course;
import com.studymatch.backend_api.entity.StudyGroup;
import com.studymatch.backend_api.service.StudyGroupService;
import com.studymatch.backend_api.service.StudentService;

import jakarta.servlet.http.HttpSession;

@Controller
public class StudentGroupsController {

    private final StudyGroupService studyGroupService;
    private final StudentService studentService;

    public StudentGroupsController(
            StudyGroupService studyGroupService,
            StudentService studentService) {
        this.studyGroupService = studyGroupService;
        this.studentService = studentService;
    }

    @GetMapping({
        "/student/browse-groups",
        "/student/browse-groups.html"
    })
    @Transactional(readOnly = true)
    public String browseGroups(Model model, HttpSession session) {

        Long studentId = StudentAuthController.activeStudentId(session);

        if (studentId == null ||
                studentService.getStudentById(studentId).isEmpty()) {
            return "redirect:/login";
        }

        List<Map<String, Object>> groups = new ArrayList<>();
        Map<String, String> courses = new LinkedHashMap<>();

        for (StudyGroup group : studyGroupService.getAllStudyGroups()) {

            Course course = group.getCourse();

            String courseId = course == null
                    ? "" : String.valueOf(course.getId());

            String courseNumber = course == null
                    ? "N/A" : String.valueOf(course.getCourseNumber());

            String courseName = course == null
                    ? "Unknown course" : course.getCourseName();

            if (course != null) {
                courses.put(courseId, courseNumber + " - " + courseName);
            }

            boolean joined = group.getMembers().stream()
                    .anyMatch(member -> studentId.equals(member.getId()));

            boolean owned = group.getCreator() != null &&
                    studentId.equals(group.getCreator().getId());

            Map<String, Object> item = new LinkedHashMap<>();

            item.put("id", group.getId());
            item.put("name", group.getGroupName());
            item.put("courseId", courseId);
            item.put("courseNumber", courseNumber);
            item.put("courseName", courseName);
            item.put("location", group.getLocation());
            item.put("description", group.getDescription());
            item.put("memberCount", group.getMembers().size());
            item.put("joined", joined);
            item.put("owned", owned);

            item.put("date", group.getMeetingTime() == null
                    ? "Not scheduled"
                    : group.getMeetingTime().format(
                        DateTimeFormatter.ofPattern(
                            "EEE, MMM d, yyyy", Locale.US)));

            item.put("time", group.getMeetingTime() == null
                    ? "Not scheduled"
                    : group.getMeetingTime().format(
                        DateTimeFormatter.ofPattern(
                            "h:mm a", Locale.US)));

            groups.add(item);
        }

        model.addAttribute("groups", groups);
        model.addAttribute("courseOptions", courses);

        return "student/browse-groups";
    }

    @PostMapping("/student/browse-groups/join")
    public String joinGroup(
            @RequestParam Long groupId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Long studentId = StudentAuthController.activeStudentId(session);

        if (studentId == null) {
            return "redirect:/login";
        }

        if (studyGroupService.joinStudyGroup(groupId, studentId)) {
            redirectAttributes.addFlashAttribute(
                    "successMessage", "You successfully joined the group!");
        } else {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", "Unable to join this study group.");
        }

        return "redirect:/student/browse-groups";
    }
}
