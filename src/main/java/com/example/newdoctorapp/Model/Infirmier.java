package com.example.newdoctorapp.Model;

import jakarta.persistence.*;

@Entity
@DiscriminatorValue("INFIRMIER")
public class Infirmier extends User {

    @Column
    private String service;

    public Infirmier() {
        super();
        setRole(Role.INFIRMIER);
    }

    public String getService() {
        return service;
    }

    public void setService(String service) {
        this.service = service;
    }
}