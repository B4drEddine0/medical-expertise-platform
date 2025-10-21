package com.example.newdoctorapp.Service;

import com.example.newdoctorapp.DAO.PatientDAO;
import com.example.newdoctorapp.Model.Patient;
import com.example.newdoctorapp.Model.SignesVitaux;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

public class PatientService {
    private final PatientDAO patientDAO;

    public PatientService() {
        this.patientDAO = new PatientDAO();
    }

    public Patient registerNewPatient(String nom, String prenom, String dateNaissance,
                                     String numeroSecuriteSociale, String telephone,
                                     String adresse, String mutuelle, String antecedents,
                                     String allergies, String traitementsEnCours,
                                     SignesVitaux signesVitaux) {

        if (patientDAO.findByNumeroSecuriteSociale(numeroSecuriteSociale).isPresent()) {
            throw new RuntimeException("Un patient avec ce numéro de sécurité sociale existe déjà");
        }

        Patient patient = new Patient();
        patient.setNom(nom);
        patient.setPrenom(prenom);
        patient.setDateNaissance(dateNaissance);
        patient.setNumeroSecuriteSociale(numeroSecuriteSociale);
        patient.setTelephone(telephone);
        patient.setAdresse(adresse);
        patient.setMutuelle(mutuelle);
        patient.setAntecedents(antecedents);
        patient.setAllergies(allergies);
        patient.setTraitementsEnCours(traitementsEnCours);
        patient.setSignesVitaux(signesVitaux);
        patient.setHeureArrivee(LocalDateTime.now());
        patient.setEnFileAttente(false);

        return patientDAO.save(patient);
    }

    public Patient updatePatientInfo(Long patientId, String telephone, String adresse,
                                     String mutuelle, String antecedents, String allergies,
                                     String traitementsEnCours) {
        Optional<Patient> patientOpt = patientDAO.findById(patientId);

        if (!patientOpt.isPresent()) {
            throw new RuntimeException("Patient introuvable");
        }

        Patient patient = patientOpt.get();
        patient.setTelephone(telephone);
        patient.setAdresse(adresse);
        patient.setMutuelle(mutuelle);
        patient.setAntecedents(antecedents);
        patient.setAllergies(allergies);
        patient.setTraitementsEnCours(traitementsEnCours);

        return patientDAO.update(patient);
    }

    public Patient updateSignesVitaux(Long patientId, SignesVitaux signesVitaux) {
        Optional<Patient> patientOpt = patientDAO.findById(patientId);

        if (!patientOpt.isPresent()) {
            throw new RuntimeException("Patient introuvable");
        }

        Patient patient = patientOpt.get();
        patient.setSignesVitaux(signesVitaux);
        patient.setHeureArrivee(LocalDateTime.now());

        return patientDAO.update(patient);
    }

    public void addToQueue(Long patientId) {
        Optional<Patient> patientOpt = patientDAO.findById(patientId);

        if (!patientOpt.isPresent()) {
            throw new RuntimeException("Patient introuvable");
        }

        Patient patient = patientOpt.get();
        patient.setEnFileAttente(true);
        patient.setHeureArrivee(LocalDateTime.now());

        patientDAO.update(patient);
    }

    public void removeFromQueue(Long patientId) {
        Optional<Patient> patientOpt = patientDAO.findById(patientId);

        if (!patientOpt.isPresent()) {
            throw new RuntimeException("Patient introuvable");
        }

        Patient patient = patientOpt.get();
        patient.setEnFileAttente(false);

        patientDAO.update(patient);
    }

    public Optional<Patient> findPatientByNumero(String numeroSecuriteSociale) {
        return patientDAO.findByNumeroSecuriteSociale(numeroSecuriteSociale);
    }

    public Optional<Patient> findPatientById(Long id) {
        return patientDAO.findById(id);
    }

    public List<Patient> getAllPatients() {
        return patientDAO.findAll();
    }

    public List<Patient> getPatientsInQueue() {
        return patientDAO.findPatientsInQueue();
    }

    public List<Patient> getPatientsByDate(LocalDate date) {
        return patientDAO.findPatientsByDate(date);
    }

    public List<Patient> getTodayPatients() {
        return getPatientsByDate(LocalDate.now());
    }

    public List<Patient> searchPatients(String searchTerm) {
        return patientDAO.findAll().stream()
            .filter(p -> p.getNom().toLowerCase().contains(searchTerm.toLowerCase()) ||
                        p.getPrenom().toLowerCase().contains(searchTerm.toLowerCase()) ||
                        p.getNumeroSecuriteSociale().contains(searchTerm))
            .collect(Collectors.toList());
    }

    public void deletePatient(Long patientId) {
        if (!patientDAO.existsById(patientId)) {
            throw new RuntimeException("Patient introuvable");
        }
        patientDAO.delete(patientId);
    }

    public void close() {
        patientDAO.close();
    }
}

