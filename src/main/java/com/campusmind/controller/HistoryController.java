package com.campusmind.controller;

import com.campusmind.entity.*;
import com.campusmind.repository.*;
import com.campusmind.service.StudentService;
import java.security.Principal;
import java.util.*;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/history")
public class HistoryController {
    private final StudentService students;
    private final ResearchEntryRepository entries;
    private final ResearchPaperRepository papers;

    public HistoryController(StudentService students, ResearchEntryRepository entries, ResearchPaperRepository papers) {
        this.students = students;
        this.entries = entries;
        this.papers = papers;
    }

    /** Newest entry of each conversation, newest conversation first. */
    static Collection<ResearchEntry> sessions(List<ResearchEntry> newestFirst) {
        Map<String, ResearchEntry> map = new LinkedHashMap<>();
        newestFirst.forEach(e -> map.putIfAbsent(e.getConversationId(), e));
        return map.values();
    }

    @GetMapping
    public String page(Principal principal, Model model) {
        Student student = students.current(principal);
        model.addAttribute("entries", entries.findByStudentOrderByCreatedAtDesc(student));
        model.addAttribute("papers", papers.findByStudentOrderByUploadedAtDesc(student));
        return "history";
    }

    @PostMapping("/questions/{id}/delete")
    public String delete(@PathVariable Long id, Principal principal, RedirectAttributes redirect) {
        entries.delete(entries.findByIdAndStudent(id, students.current(principal))
                .orElseThrow(NotFoundException::new));
        redirect.addFlashAttribute("success", "Question deleted.");
        return "redirect:/history";
    }
}
