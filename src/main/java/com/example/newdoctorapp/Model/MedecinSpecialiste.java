package com.example.newdoctorapp.Model;

import jakarta.persistence.*;

@Entity
@DiscriminatorValue("SPECIALISTE")
public class MedecinSpecialiste extends User {

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 30)
    private Specialite specialite;

    @Column
    private Float tarifConsultation;

    @Column
    private Integer dureeMoyenneConsultation;

    public enum Specialite {
        CARDIOLOGIE, DERMATOLOGIE, NEUROLOGIE, ORTHOPEDIE,
        PEDIATRIE, PSYCHIATRIE, RHUMATOLOGIE, PNEUMOLOGIE,
        GASTRO_ENTEROLOGIE, ENDOCRINOLOGIE, NEPHROLOGIE
    }

    public MedecinSpecialiste() {
        super();
        setRole(Role.MEDECIN_SPECIALISTE);
    }

    // Getters and setters
    public Specialite getSpecialite() {
        return specialite;
    }

    public void setSpecialite(Specialite specialite) {
        this.specialite = specialite;
    }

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