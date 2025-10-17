package com.example.newdoctorapp.Model;

import jakarta.persistence.*;

@Entity
@DiscriminatorValue("MEDECIN_GENERALISTE")
public class MedecinGeneraliste extends User {

    @Column
    private Float tarifConsultation;

    @Column
    private Integer dureeMoyenneConsultation;

    public MedecinGeneraliste() {
        super();
        setRole(Role.MEDECIN_GENERALISTE);
    }

    // Getters and setters
    public Float getTarifConsultation() {
        return tarifConsultation;
    }

    public void setTarifConsultation(Float tarifConsultation) {
        this.tarifConsultation = tarifConsultation;
    }

    public Integer getDureeMoyenneConsultation() {
        return dureeMoyenneConsultation;
    }

    public void setDureeMoyenneConsultation(Integer dureeMoyenneConsultation) {
        this.dureeMoyenneConsultation = dureeMoyenneConsultation;
    }
}