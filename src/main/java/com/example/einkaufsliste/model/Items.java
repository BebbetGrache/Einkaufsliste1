package com.example.einkaufsliste.model;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public class Items
{
    @NotBlank
    @Size(max = 40)
    private String title;

    private String category;

    @Size(max = 500)
    private String description;
    public Items()
    {
        //no args constructor
    }
    public Items(String title, String category, String description)
    {
        this.title = title;
        this.category = category;
        this.description = description;
    }

    public String getTitle()
    {
        return title;
    }

    public String getDescription()
    {
        return description;
    }

    public String getCategory()
    {
        return category;
    }

    public void setTitle(String title)
    {
        this.title = title;
    }

    public void setDescription(String description)
    {
        this.description = description;
    }

    public void setCategory(String category)
    {
        this.category = category;
    }
}
