package com.example.newdoctorapp.Model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "demandes_expertise")
public class DemandeExpertise {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @OneToOne
    @JoinColumn(name = "consultation_id", nullable = false)
    private Consultation consultation;

    @ManyToOne
    @JoinColumn(name = "specialiste_id", nullable = false)
    private MedecinSpecialiste specialiste;

    @ManyToOne
    @JoinColumn(name = "creneau_id", nullable = false)
    private Creneau creneau;

    @Column(columnDefinition = "TEXT", nullable = false)
    private String questionPosee;

    @Column(columnDefinition = "TEXT")
    private String donneesAnalyses;

    @Column(columnDefinition = "TEXT")
    private String avisMedical;

    @Column(columnDefinition = "TEXT")
    private String recommandations;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private PrioriteExpertise priorite;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private StatutExpertise statut;

    @Column(nullable = false)
    private LocalDateTime dateCreation;

    private LocalDateTime dateReponse;

    @Column(nullable = false)
    private Float coutExpertise;

    public DemandeExpertise() {
        this.dateCreation = LocalDateTime.now();
        this.statut = StatutExpertise.EN_ATTENTE;
    }

    public DemandeExpertise(Consultation consultation, MedecinSpecialiste specialiste, Creneau creneau,
                            String questionPosee, String donneesAnalyses, PrioriteExpertise priorite) {
        this.consultation = consultation;
        this.specialiste = specialiste;
        this.creneau = creneau;
        this.questionPosee = questionPosee;
        this.donneesAnalyses = donneesAnalyses;
        this.priorite = priorite;
        this.dateCreation = LocalDateTime.now();
        this.statut = StatutExpertise.EN_ATTENTE;
        this.coutExpertise = specialiste.getTarifConsultation();
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Consultation getConsultation() {
        return consultation;
    }

    public void setConsultation(Consultation consultation) {
        this.consultation = consultation;
    }

    public MedecinSpecialiste getSpecialiste() {
        return specialiste;
    }

    public void setSpecialiste(MedecinSpecialiste specialiste) {
        this.specialiste = specialiste;
    }

    public Creneau getCreneau() {
        return creneau;
    }

    public void setCreneau(Creneau creneau) {
        this.creneau = creneau;
    }

    public String getQuestionPosee() {
        return questionPosee;
    }

    public void setQuestionPosee(String questionPosee) {
        this.questionPosee = questionPosee;
    }

    public String getDonneesAnalyses() {
        return donneesAnalyses;
    }

    public void setDonneesAnalyses(String donneesAnalyses) {
        this.donneesAnalyses = donneesAnalyses;
    }

    public String getAvisMedical() {
        return avisMedical;
    }

    public void setAvisMedical(String avisMedical) {
        this.avisMedical = avisMedical;
    }

    public String getRecommandations() {
        return recommandations;
    }

    public void setRecommandations(String recommandations) {
        this.recommandations = recommandations;
    }

    public PrioriteExpertise getPriorite() {
        return priorite;
    }

    public void setPriorite(PrioriteExpertise priorite) {
        this.priorite = priorite;
    }

    public StatutExpertise getStatut() {
        return statut;
    }

    public void setStatut(StatutExpertise statut) {
        this.statut = statut;
    }

    public LocalDateTime getDateCreation() {
        return dateCreation;
    }

    public void setDateCreation(LocalDateTime dateCreation) {
        this.dateCreation = dateCreation;
    }

    public LocalDateTime getDateReponse() {
        return dateReponse;
    }

    public void setDateReponse(LocalDateTime dateReponse) {
        this.dateReponse = dateReponse;
    }

    public Float getCoutExpertise() {
        return coutExpertise;
    }

    public void setCoutExpertise(Float coutExpertise) {
        this.coutExpertise = coutExpertise;
    }
}