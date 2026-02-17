package com.example.einkaufsliste.web;

import com.example.einkaufsliste.Items;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import jakarta.validation.Valid;
import org.springframework.validation.BindingResult;

import java.util.ArrayList;
import java.util.List;


@Controller
public class EditListController {

    private final List<Items> items = new ArrayList<>();

    @GetMapping("/edit-list")
    public String editList(Model model)
    {
        model.addAttribute("item", new Items());
        model.addAttribute("items", items);
        return "edit-list";
    }
    @PostMapping("/edit-list")
    public String editListPost(@Valid @ModelAttribute("item") Items item,
                               BindingResult bindingResult,
                               Model model) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("items", items);
            return "edit-list";
        }
        items.addFirst(item);
        return "redirect:/edit-list";
    }
}