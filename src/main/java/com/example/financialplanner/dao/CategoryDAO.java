package com.example.financialplanner.dao;

import com.example.financialplanner.model.Category;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class CategoryDAO extends BaseDAO {
    private static List<Category> categories = Collections.synchronizedList(new ArrayList<>());

    public CategoryDAO() {
        super();
        if (categories.isEmpty()) {
            addCategory(new Category("Gaji", "Income"));
            addCategory(new Category("Freelance", "Income"));
            addCategory(new Category("Investasi", "Income"));
            addCategory(new Category("Hadiah", "Income"));
            addCategory(new Category("Lain-lain Pemasukan", "Income"));

            addCategory(new Category("Makanan", "Expense"));
            addCategory(new Category("Transportasi", "Expense"));
            addCategory(new Category("Perumahan", "Expense"));
            addCategory(new Category("Tagihan", "Expense"));
            addCategory(new Category("Hiburan", "Expense"));
            addCategory(new Category("Kesehatan", "Expense"));
            addCategory(new Category("Belanja", "Expense"));
            addCategory(new Category("Lain-lain Pengeluaran", "Expense"));
            logOperation("Default categories initialized.");
        }
    }

    public void addCategory(Category category) {
        boolean exists = categories.stream()
                                  .anyMatch(c -> c.getName().equalsIgnoreCase(category.getName()) &&
                                                 c.getType().equalsIgnoreCase(category.getType()));
        if (!exists) {
            categories.add(category);
            logOperation("Category added: " + category.getName() + " (" + category.getType() + ")");
        } else {
            logOperation("Category already exists: " + category.getName() + " (" + category.getType() + ")");
        }
    }

    public List<Category> getCategoriesByType(String type) {
        List<Category> filteredCategories = new ArrayList<>();
        for (Category c : categories) {
            if (c.getType().equalsIgnoreCase(type)) {
                filteredCategories.add(c);
            }
        }
        return filteredCategories;
    }
}
