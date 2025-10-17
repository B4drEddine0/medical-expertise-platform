package com.example.newdoctorapp.Model;

import jakarta.persistence.Embeddable;

@Embeddable
public class SignesVitaux {
    private String tensionArterielle;
    private Integer frequenceCardiaque;
    private Double temperatureCorporelle;
    private Integer frequenceRespiratoire;
    private Double poids;
    private Double taille;

    public SignesVitaux() {}

    public SignesVitaux(String tensionArterielle, Integer frequenceCardiaque, Double temperatureCorporelle,
                        Integer frequenceRespiratoire, Double poids, Double taille) {
        this.tensionArterielle = tensionArterielle;
        this.frequenceCardiaque = frequenceCardiaque;
        this.temperatureCorporelle = temperatureCorporelle;
        this.frequenceRespiratoire = frequenceRespiratoire;
        this.poids = poids;
        this.taille = taille;
    }

    public String getTensionArterielle() {
        return tensionArterielle;
    }

    public void setTensionArterielle(String tensionArterielle) {
        this.tensionArterielle = tensionArterielle;
    }

    public Integer getFrequenceCardiaque() {
        return frequenceCardiaque;
    }

    public void setFrequenceCardiaque(Integer frequenceCardiaque) {
        this.frequenceCardiaque = frequenceCardiaque;
    }

    public Double getTemperatureCorporelle() {
        return temperatureCorporelle;
    }

    public void setTemperatureCorporelle(Double temperatureCorporelle) {
        this.temperatureCorporelle = temperatureCorporelle;
    }

    public Integer getFrequenceRespiratoire() {
        return frequenceRespiratoire;
    }

    public void setFrequenceRespiratoire(Integer frequenceRespiratoire) {
        this.frequenceRespiratoire = frequenceRespiratoire;
    }

    public Double getPoids() {
        return poids;
    }

    public void setPoids(Double poids) {
        this.poids = poids;
    }

    public Double getTaille() {
        return taille;
    }

    public void setTaille(Double taille) {
        this.taille = taille;
    }
}