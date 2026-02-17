package com.example.einkaufsliste.controller;

import com.example.einkaufsliste.model.Items;
import jakarta.validation.Valid;
import com.example.einkaufsliste.service.OrderService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class OrderController {

    private final OrderService orderService;

    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }

    @GetMapping("/edit-list")
    public String editList(Model model) {
        model.addAttribute("item", new Items());
        model.addAttribute("itemList", orderService.getItemList());
        return "edit-list";
    }

    @PostMapping("/edit-list")
    public String editListPost(@Valid @ModelAttribute("item") Items item,
                               BindingResult bindingResult,
                               Model model) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("itemList", orderService.getItemList());
            return "edit-list";
        }
        orderService.addItem(item);
        return "redirect:/edit-list";
    }

    @PostMapping("/edit-list/reset")
    public String resetList() {
        orderService.clearItems();
        return "redirect:/edit-list";
    }
}
