package com.example.einkaufsliste.repository;

import com.example.einkaufsliste.model.Items;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.List;

@Repository
public class OrderRepository {

    private final List<Items> itemList = new ArrayList<>();

    public List<Items> getItemList() {
        return itemList;
    }

    public void addItem(Items item) {
        itemList.addFirst(item);
    }

    public void clearItems() {
        itemList.clear();
    }
}
