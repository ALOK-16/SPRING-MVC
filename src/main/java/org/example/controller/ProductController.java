package org.example.controller;

import org.example.dao.ProductDao;
import org.example.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

@Controller
public class ProductController
{
    @Autowired
    private ProductDao productDao;


    @RequestMapping("/add-product")
    public String addProduct()
    {

        return "add-product-form";
    }

    @RequestMapping(value = "/handle-product",method = RequestMethod.POST)
    public String handleProduct(@ModelAttribute Product product)
    {
       productDao.createProduct(product);
       return "redirect:/add-product" ;
    }

    @RequestMapping(value = "/remove-product/{id}")
    public String removeProduct(@PathVariable("id") int id)
    {
        productDao.deleteProduct(id);
        return "redirect:/add-product";
    }

    @RequestMapping(value = "/update-product/{id}",method = RequestMethod.GET)
    public String viewUpdateProductForm(@PathVariable("id") int id,Model m)
    {
         Product pro=productDao.getSingleProduct(id);
        m.addAttribute("pro",pro);
        return "update-product-form";
    }

    @RequestMapping(value = "/update-product/{id}",method = RequestMethod.POST)
    public String updateProduct(@PathVariable("id") int id,@ModelAttribute Product product)
    {
        product.setProId(id);
        productDao.createProduct(product);
        return "redirect:/add-product";
    }
}
