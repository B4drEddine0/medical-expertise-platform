package com.example.newdoctorapp.Model;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Entity
@Table(name = "file_attente")
public class FileAttente {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "patient_id", nullable = false)
    private Patient patient;

    @ManyToOne
    @JoinColumn(name = "medecin_id", nullable = false)
    private User medecin;

    @Column(nullable = false)
    private LocalDate dateVisite;

    @Column(nullable = false)
    private Integer numeroOrdre;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutFile statut;

    @Enumerated(EnumType.STRING)
    private PrioriteFile priorite;

    @Column(name = "heure_arrivee")
    private LocalDateTime heureArrivee;

    @Column(name = "heure_appel")
    private LocalDateTime heureAppel;

    @Column(columnDefinition = "TEXT")
    private String motifVisite;

    public enum StatutFile {
        EN_ATTENTE, APPELE, EN_CONSULTATION, TERMINE, ANNULE
    }

    public enum PrioriteFile {
        NORMALE, URGENTE, TRES_URGENTE
    }

    public FileAttente() {
    }

    public FileAttente(Patient patient, User medecin, LocalDate dateVisite, Integer numeroOrdre) {
        this.patient = patient;
        this.medecin = medecin;
        this.dateVisite = dateVisite;
        this.numeroOrdre = numeroOrdre;
        this.statut = StatutFile.EN_ATTENTE;
        this.priorite = PrioriteFile.NORMALE;
        this.heureArrivee = LocalDateTime.now();
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Patient getPatient() {
        return patient;
    }

    public void setPatient(Patient patient) {
        this.patient = patient;
    }

    public User getMedecin() {
        return medecin;
    }

    public void setMedecin(User medecin) {
        this.medecin = medecin;
    }

    public LocalDate getDateVisite() {
        return dateVisite;
    }

    public void setDateVisite(LocalDate dateVisite) {
        this.dateVisite = dateVisite;
    }

    public Integer getNumeroOrdre() {
        return numeroOrdre;
    }

    public void setNumeroOrdre(Integer numeroOrdre) {
        this.numeroOrdre = numeroOrdre;
    }

    public StatutFile getStatut() {
        return statut;
    }

    public void setStatut(StatutFile statut) {
        this.statut = statut;
    }

    public PrioriteFile getPriorite() {
        return priorite;
    }

    public void setPriorite(PrioriteFile priorite) {
        this.priorite = priorite;
    }

    public LocalDateTime getHeureArrivee() {
        return heureArrivee;
    }

    public void setHeureArrivee(LocalDateTime heureArrivee) {
        this.heureArrivee = heureArrivee;
    }

    public LocalDateTime getHeureAppel() {
        return heureAppel;
    }

    public void setHeureAppel(LocalDateTime heureAppel) {
        this.heureAppel = heureAppel;
    }

    public String getMotifVisite() {
        return motifVisite;
    }

    public void setMotifVisite(String motifVisite) {
        this.motifVisite = motifVisite;
    }
}