package com.example.newdoctorapp.Model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "creneaux")
public class Creneau {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "specialiste_id", nullable = false)
    private MedecinSpecialiste specialiste;

    @Column(nullable = false)
    private LocalDateTime heureDebut;

    @Column(nullable = false)
    private LocalDateTime heureFin;

    @Column(nullable = false)
    private boolean disponible = true;

    @OneToMany(mappedBy = "creneau", cascade = CascadeType.ALL)
    private java.util.List<DemandeExpertise> demandesExpertise = new java.util.ArrayList<>();

    public Creneau() {}

    public Creneau(MedecinSpecialiste specialiste, LocalDateTime heureDebut, LocalDateTime heureFin) {
        this.specialiste = specialiste;
        this.heureDebut = heureDebut;
        this.heureFin = heureFin;
    }

    public boolean isPasse() {
        return LocalDateTime.now().isAfter(heureFin);
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public MedecinSpecialiste getSpecialiste() {
        return specialiste;
    }

    public void setSpecialiste(MedecinSpecialiste specialiste) {
        this.specialiste = specialiste;
    }

    public LocalDateTime getHeureDebut() {
        return heureDebut;
    }

    public void setHeureDebut(LocalDateTime heureDebut) {
        this.heureDebut = heureDebut;
    }

    public LocalDateTime getHeureFin() {
        return heureFin;
    }

    public void setHeureFin(LocalDateTime heureFin) {
        this.heureFin = heureFin;
    }

    public boolean isDisponible() {
        return disponible;
    }

    public void setDisponible(boolean disponible) {
        this.disponible = disponible;
    }

    public java.util.List<DemandeExpertise> getDemandesExpertise() {
        return demandesExpertise;
    }

    public void setDemandesExpertise(java.util.List<DemandeExpertise> demandesExpertise) {
        this.demandesExpertise = demandesExpertise;
    }
}