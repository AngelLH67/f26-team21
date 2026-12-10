package com.studymatch.backend_api.controller;

import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;
import java.util.regex.Pattern;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import com.studymatch.backend_api.entity.*;
import com.studymatch.backend_api.repository.StudentRepository;
import com.studymatch.backend_api.service.CourseService;
import com.studymatch.backend_api.service.StudyGroupService;

@Controller
public class StudentWorkspaceController {
    private final StudentRepository students;
    private final CourseService courses;
    private final StudyGroupService groups;
    private static final List<String> DAYS = List.of("monday", "tuesday", "wednesday", "thursday", "friday");
    private static final DateTimeFormatter CLOCK = DateTimeFormatter.ofPattern("HH:mm");
    private static final Pattern SLOT = Pattern.compile("(Monday|Tuesday|Wednesday|Thursday|Friday) ([0-9]{2}:[0-9]{2})-([0-9]{2}:[0-9]{2})");

    public StudentWorkspaceController(StudentRepository students, CourseService courses, StudyGroupService groups) {
        this.students = students; this.courses = courses; this.groups = groups;
    }
    private Student current(HttpSession session) {
        Long id = StudentAuthController.activeStudentId(session);
        return id == null ? null : students.findById(id).orElse(null);
    }
    private static String value(Object object, String fallback) {
        return object == null || object.toString().isBlank() ? fallback : object.toString();
    }
    private static Map<String,Object> courseRow(Course c) {
        return Map.of("id",c.getId(),"number",value(c.getCourseNumber(),""),"name",value(c.getCourseName(),"Unknown course"),"instructor",value(c.getInstructor(),"Not specified"));
    }
    private static List<Map<String,Object>> courseRows(Collection<Course> list) {
        return list.stream().sorted(Comparator.comparing(c -> value(c.getCourseNumber(),""))).map(StudentWorkspaceController::courseRow).toList();
    }
    @GetMapping({"/student/dashboard", "/student/index.html", "/student", "/student/"})
    @Transactional(readOnly=true)
    public String dashboard(Model model,HttpSession session) {
        Student student=current(session);
        if(student==null)return "redirect:/login";
        model.addAttribute("studentName",value(student.getName(),"Student"));
        return "student/dashboard";
    }
    @GetMapping("/student/edit-profile.html")
    public String legacyEdit(){return "redirect:/student/edit-profile";}
    @GetMapping("/student/create-profile.html")
    public String legacySignup(){return "redirect:/student/create-profile";}
    @GetMapping("/student/create-group.html")
    public String legacyGroup(){return "redirect:/student/create-group";}

    @GetMapping({"/student/manage-courses","/student/manage-courses.html"})
    @Transactional(readOnly=true)
    public String manage(Model model,HttpSession session) {
        Student student=current(session);
        if(student==null)return "redirect:/login";
        model.addAttribute("courses",courseRows(student.getCourses()));
        return "student/manage-courses";
    }
    @GetMapping({"/student/add-courses","/student/add-courses.html"})
    @Transactional(readOnly=true)
    public String add(Model model,HttpSession session) {
        Student student=current(session);
        if(student==null)return "redirect:/login";
        Set<Long> ids=student.getCourses().stream().map(Course::getId).collect(Collectors.toSet());
        model.addAttribute("courses",courseRows(courses.getAllCourses().stream().filter(c -> !ids.contains(c.getId())).toList()));
        return "student/add-courses";
    }
    @PostMapping("/student/add-courses")
    @Transactional
    public String enroll(@RequestParam Long courseId,HttpSession session,RedirectAttributes flash) {
        Student student=current(session);
        if(student==null)return "redirect:/login";
        Course course=courses.getCourseById(courseId).orElse(null);
        if(course==null){flash.addFlashAttribute("errorMessage","Course not found.");return "redirect:/student/add-courses";}
        if(student.getCourses().stream().noneMatch(c->courseId.equals(c.getId())))student.getCourses().add(course);
        students.save(student);
        flash.addFlashAttribute("successMessage","Course added to your schedule.");
        return "redirect:/student/manage-courses";
    }
    @PostMapping("/student/manage-courses/remove")
    @Transactional
    public String remove(@RequestParam Long courseId,HttpSession session,RedirectAttributes flash) {
        Student student=current(session);
        if(student==null)return "redirect:/login";
        student.getCourses().removeIf(c->courseId.equals(c.getId()));
        students.save(student);
        flash.addFlashAttribute("successMessage","Course removed from your schedule.");
        return "redirect:/student/manage-courses";
    }
    @GetMapping({"/student/browse-students","/student/browse-students.html"})
    @Transactional(readOnly=true)
    public String browse(Model model,HttpSession session) {
        Student student=current(session);
        if(student==null)return "redirect:/login";
        List<Map<String,Object>> rows=new ArrayList<>();
        for(Student person:students.findAll()) {
            if(student.getId().equals(person.getId()))continue;
            String name=value(person.getName(),"Student");
            String initials=Arrays.stream(name.trim().split("\\s+")).filter(w->!w.isEmpty()).limit(2).map(w->w.substring(0,1)).collect(Collectors.joining()).toUpperCase(Locale.ROOT);
            String ids=person.getCourses().stream().map(c->String.valueOf(c.getId())).collect(Collectors.joining(" "));
            String labels=person.getCourses().stream().map(c->value(c.getCourseNumber(),"Unknown course")).sorted().collect(Collectors.joining(", "));
            rows.add(Map.of("name",name,"initials",initials,"major",value(person.getMajor(),"Not specified"),"style",value(person.getStudyPreferences(),"Not specified"),"availability",value(person.getAvailability(),"Not specified"),"courseIds",ids,"courseLabel",value(labels,"No courses yet")));
        }
        model.addAttribute("students",rows);
        model.addAttribute("courses",courseRows(courses.getAllCourses()));
        return "student/browse-students";
    }
    private static Map<String,String> parseSchedule(String text) {
        Map<String,String> result=new LinkedHashMap<>();
        if(text==null || text.isBlank())return result;
        for(String piece:text.split(";")) {
            var match=SLOT.matcher(piece.trim());
            if(!match.matches())return new LinkedHashMap<>();
            try {
                LocalTime start=LocalTime.parse(match.group(2));
                LocalTime end=LocalTime.parse(match.group(3));
                if(!start.isBefore(end))return new LinkedHashMap<>();
            } catch(java.time.DateTimeException e){return new LinkedHashMap<>();}
            String day=match.group(1).toLowerCase(Locale.ROOT);
            result.put(day+"Start",match.group(2)); result.put(day+"End",match.group(3));
        }
        return result;
    }
    @GetMapping({"/student/availability","/student/availability.html"})
    @Transactional(readOnly=true)
    public String availability(Model model,HttpSession session) {
        Student student=current(session);
        if(student==null)return "redirect:/login";
        String stored=value(student.getAvailability(),"");
        Map<String,String> schedule=parseSchedule(stored);
        List<Map<String,String>> matches=new ArrayList<>();
        for(StudyGroup group:groups.getAllStudyGroups()) {
            LocalDateTime when=group.getMeetingTime();
            if(when==null || when.isBefore(LocalDateTime.now()))continue;
            String day=when.getDayOfWeek().name().toLowerCase(Locale.ROOT);
            String start=schedule.get(day+"Start"),end=schedule.get(day+"End");
            if(start==null||end==null)continue;
            if(when.toLocalTime().isBefore(LocalTime.parse(start))||when.toLocalTime().isAfter(LocalTime.parse(end)))continue;
            matches.add(Map.of("name",value(group.getGroupName(),"Study group"),"course",group.getCourse()==null?"Unknown course":value(group.getCourse().getCourseNumber(),"Unknown course"),"when",when.format(DateTimeFormatter.ofPattern("EEE, MMM d, h:mm a",Locale.US)),"location",value(group.getLocation(),"Not specified")));
        }
        model.addAttribute("schedule",schedule);
        model.addAttribute("legacyAvailability",schedule.isEmpty()?stored:"");
        model.addAttribute("matches",matches);
        return "student/availability";
    }
    @PostMapping("/student/availability")
    @Transactional
    public String saveAvailability(@RequestParam Map<String,String> form,HttpSession session,RedirectAttributes flash) {
        Student student=current(session);
        if(student==null)return "redirect:/login";
        List<String> slots=new ArrayList<>();
        for(String day:DAYS){
            String a=form.getOrDefault(day+"Start",""), b=form.getOrDefault(day+"End","");
            if(a.isBlank()&&b.isBlank())continue;
            try {
                LocalTime start=LocalTime.parse(a), end=LocalTime.parse(b);
                if(!start.isBefore(end))throw new IllegalArgumentException();
                slots.add(day.substring(0,1).toUpperCase(Locale.ROOT)+day.substring(1)+" "+start.format(CLOCK)+"-"+end.format(CLOCK));
            } catch(java.time.DateTimeException|IllegalArgumentException e){flash.addFlashAttribute("errorMessage","Enter valid start and end times for each selected day.");return "redirect:/student/availability";}
        }
        student.setAvailability(String.join("; ",slots)); students.save(student);
        flash.addFlashAttribute("successMessage","Your availability has been saved.");
        return "redirect:/student/availability";
    }
}
