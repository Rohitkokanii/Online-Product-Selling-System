package com.dao;

import com.model.Product;
import com.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;

public class ProductDAO {

    @SuppressWarnings("unchecked")
    public List<Product> getAllProducts() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        List<Product> list = session.createQuery("FROM Product").list();
        session.close();
        return list;
    }

    public Product getProductById(int id) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Product p = (Product) session.get(Product.class, id);
        session.close();
        return p;
    }

    public void addProduct(Product product) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();
        session.save(product);
        tx.commit();
        session.close();
    }

    public void updateProduct(Product product) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();
        session.update(product);
        tx.commit();
        session.close();
    }

    public void deleteProduct(int id) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = session.beginTransaction();
        Product p = (Product) session.get(Product.class, id);
        if (p != null) session.delete(p);
        tx.commit();
        session.close();
    }
}
