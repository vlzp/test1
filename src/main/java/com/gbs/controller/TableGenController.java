package com.gbs.controller;

import com.gbs.service.TableGenService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class TableGenController {

    @Autowired
    private TableGenService tableGenService;

    @GetMapping("/")
    public String index() {
        return "index";
    }

    @PostMapping("/generate")
    public String generate(@RequestParam String userInput, Model model) {
        try {
            String sql = tableGenService.generateTable(userInput);
            model.addAttribute("sql", sql);
            model.addAttribute("userInput", userInput);
        } catch (Exception e) {
            model.addAttribute("error", "오류가 발생했습니다: " + e.getMessage());
        }
        return "index";
    }
}
