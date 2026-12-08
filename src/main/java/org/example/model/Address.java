package org.example.model;

import jakarta.persistence.Embeddable;

@Embeddable
public class Address
{
    private String City;
    private Long PinCode;

    public String getCity() {
        return City;
    }

    public void setCity(String city) {
        City = city;
    }

    public Long getPinCode() {
        return PinCode;
    }

    public void setPinCode(long pinCode) {
        PinCode = pinCode;
    }

    @Override
    public String toString() {
        return "Address{" +
                "City='" + City + '\'' +
                ", PinCode=" + PinCode +
                '}';
    }
}
