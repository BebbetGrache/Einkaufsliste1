package com.example.einkaufsliste.service;

import com.example.einkaufsliste.model.Items;
import com.example.einkaufsliste.repository.OrderRepository;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class OrderService {

    private final OrderRepository orderRepository;

    public OrderService(OrderRepository orderRepository) {
        this.orderRepository = orderRepository;
    }

    public List<Items> getItemList() {
        return orderRepository.getItemList();
    }

    public void addItem(Items item) {
        orderRepository.addItem(item);
    }

    public void clearItems() {
        orderRepository.clearItems();
    }
}
