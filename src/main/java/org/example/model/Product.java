package org.example.model;

import jakarta.persistence.*;

@Entity
public class Product
{
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Id
    private int ProId;
    private String ProName;
    private String ProDesc;
    private Long Price;

    public int getProId() {
        return ProId;
    }

    public void setProId(int proId) {
        ProId = proId;
    }

    public Long getPrice() {
        return Price;
    }

    public void setPrice(Long price) {
        Price = price;
    }

    public String getProDesc() {
        return ProDesc;
    }

    public void setProDesc(String proDesc) {
        ProDesc = proDesc;
    }

    public String getProName() {
        return ProName;
    }

    public void setProName(String proName) {
        ProName = proName;
    }
}
