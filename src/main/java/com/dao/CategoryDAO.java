package com.dao;

import com.model.Category;
import com.util.HibernateUtil;
import org.hibernate.*;

import java.util.List;

public class CategoryDAO {
  @SuppressWarnings("unchecked")
  public List<Category> getAllCategories() {
    Session session = HibernateUtil.getSessionFactory().openSession();
    List<Category> list = session.createQuery("FROM Category").list();
    session.close();
    return list;
  }

  public Category getCategoryById(int id) {
    Session session = HibernateUtil.getSessionFactory().openSession();
    Category c = (Category) session.get(Category.class, id);
    session.close();
    return c;
    
  }

}
