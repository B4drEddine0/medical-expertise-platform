package com.example.newdoctorapp.Service;

import com.example.newdoctorapp.DAO.ConsultationDAO;
import com.example.newdoctorapp.DAO.PatientDAO;
import com.example.newdoctorapp.DAO.UserDAO;
import com.example.newdoctorapp.Model.Consultation;
import com.example.newdoctorapp.Model.Patient;
import com.example.newdoctorapp.Model.StatutConsultation;
import com.example.newdoctorapp.Model.User;

import java.util.List;
import java.util.Optional;

public class ConsultationService {
    private final ConsultationDAO consultationDAO;
    private final PatientDAO patientDAO;
    private final UserDAO userDAO;

    public ConsultationService() {
        this.consultationDAO = new ConsultationDAO();
        this.patientDAO = new PatientDAO();
        this.userDAO = new UserDAO();
    }

    public Consultation createConsultation(Long patientId, Long medecinId, String motif, String observations) {
        Patient patient = patientDAO.findById(patientId).orElseThrow(() -> new RuntimeException("Patient introuvable"));
        User medecin = userDAO.findById(medecinId).orElseThrow(() -> new RuntimeException("Médecin introuvable"));
        Consultation c = new Consultation(patient, medecin, motif, observations);
        return consultationDAO.save(c);
    }

    public Consultation updateNotes(Long consultationId, String examenClinique, String symptomes, String diagnostic, String traitement) {
        Consultation c = consultationDAO.findById(consultationId).orElseThrow(() -> new RuntimeException("Consultation introuvable"));
        c.setExamenClinique(examenClinique);
        c.setSymptomes(symptomes);
        c.setDiagnostic(diagnostic);
        c.setTraitement(traitement);
        return consultationDAO.update(c);
    }

    public Consultation updateConsultation(Long consultationId, String motif, String observations, 
                                          String examenClinique, String symptomes, String diagnostic, String traitement) {
        Consultation c = consultationDAO.findById(consultationId).orElseThrow(() -> new RuntimeException("Consultation introuvable"));
        c.setMotif(motif);
        c.setObservations(observations);
        c.setExamenClinique(examenClinique);
        c.setSymptomes(symptomes);
        c.setDiagnostic(diagnostic);
        c.setTraitement(traitement);
        return consultationDAO.update(c);
    }

    public Consultation changeStatus(Long consultationId, StatutConsultation statut) {
        Consultation c = consultationDAO.findById(consultationId).orElseThrow(() -> new RuntimeException("Consultation introuvable"));
        c.setStatut(statut);
        return consultationDAO.update(c);
    }

    public List<Consultation> listForDoctor(Long medecinId) {
        return consultationDAO.findByMedecinId(medecinId);
    }

    public List<Consultation> listForPatient(Long patientId) {
        return consultationDAO.findByPatientId(patientId);
    }

    public Optional<Consultation> findById(Long id) {
        return consultationDAO.findById(id);
    }

    public void close() {
        consultationDAO.close();
        patientDAO.close();
        userDAO.close();
    }
}
