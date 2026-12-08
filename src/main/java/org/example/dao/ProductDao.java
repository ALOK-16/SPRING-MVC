package org.example.dao;

import org.example.model.Product;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import jakarta.transaction.Transactional;

import java.util.List;

@Repository
public class ProductDao {

    @Autowired
    private SessionFactory sessionFactory;

    // CREATE
    @Transactional
    public void createProduct(Product product) {
        Session session = sessionFactory.getCurrentSession();
        session.merge(product);   // Hibernate 6 style
    }

    // GET ALL PRODUCTS
    @Transactional
    public List<Product> getAllProduct() {
        Session session = sessionFactory.getCurrentSession();
        return session.createQuery("from Product", Product.class).list();
    }

    // DELETE SINGLE PRODUCT
    @Transactional
    public void deleteProduct(int pid) {
        Session session = sessionFactory.getCurrentSession();
        Product p = session.get(Product.class, pid);
        if (p != null) {
            session.remove(p);
        }
    }

    // GET SINGLE PRODUCT
    @Transactional
    public Product getSingleProduct(int pid) {
        Session session = sessionFactory.getCurrentSession();
        return session.get(Product.class, pid);
    }
}
