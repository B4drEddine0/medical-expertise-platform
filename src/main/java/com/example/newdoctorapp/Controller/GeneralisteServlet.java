package com.example.newdoctorapp.Controller;

import com.example.newdoctorapp.Model.Consultation;
import com.example.newdoctorapp.Model.Role;
import com.example.newdoctorapp.Model.StatutConsultation;
import com.example.newdoctorapp.Service.ConsultationService;
import com.example.newdoctorapp.Service.PatientService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.Optional;
import com.example.newdoctorapp.Model.Patient;

@WebServlet(name = "GeneralisteServlet", urlPatterns = {"/generaliste", "/generaliste/*"})
public class GeneralisteServlet extends HttpServlet {
    private ConsultationService consultationService;
    private PatientService patientService;

    @Override
    public void init() {
        consultationService = new ConsultationService();
        patientService = new PatientService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();
        if (path == null || "/".equals(path) || "/dashboard".equals(path)) {
            showDashboard(request, response);
        } else if ("/patient".equals(path)) {
            showPatientDetails(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();
        if (path == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        switch (path) {
            case "/create-consultation":
                createConsultation(request, response);
                break;
            case "/change-status":
                changeStatus(request, response);
                break;
            case "/update-notes":
                updateNotes(request, response);
                break;
            case "/update-patient":
                updatePatient(request, response);
                break;
            case "/update-consultation":
                updateConsultation(request, response);
                break;
            case "/update-vital-signs":
                updateVitalSigns(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void showDashboard(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Long doctorId = session != null ? (Long) session.getAttribute("userId") : null;
        Role role = session != null ? (Role) session.getAttribute("userRole") : null;
        if (doctorId == null || role != Role.MEDECIN_GENERALISTE) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        List<Consultation> myConsultations = consultationService.listForDoctor(doctorId);
        request.setAttribute("queuePatients", patientService.getPatientsInQueue());
        request.setAttribute("myConsultations", myConsultations);
        request.setAttribute("allPatients", patientService.getAllPatients());
        request.getRequestDispatcher("/generaliste.jsp").forward(request, response);
    }

    private void createConsultation(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            HttpSession session = request.getSession(false);
            Long doctorId = session != null ? (Long) session.getAttribute("userId") : null;
            Long patientId = Long.parseLong(request.getParameter("patientId"));
            String motif = request.getParameter("motif");
            String observations = request.getParameter("observations");
            consultationService.createConsultation(patientId, doctorId, motif, observations);
            try { patientService.removeFromQueue(patientId); } catch (Exception ignored) {}
            response.sendRedirect(request.getContextPath() + "/generaliste?success=Consultation créée");
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/generaliste?error=" + e.getMessage());
        }
    }

    private void changeStatus(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            Long consultationId = Long.parseLong(request.getParameter("consultationId"));
            StatutConsultation statut = StatutConsultation.valueOf(request.getParameter("statut"));
            consultationService.changeStatus(consultationId, statut);
            response.sendRedirect(request.getContextPath() + "/generaliste?success=Statut mis à jour");
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/generaliste?error=" + e.getMessage());
        }
    }

    private void updateNotes(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            Long consultationId = Long.parseLong(request.getParameter("consultationId"));
            String examenClinique = request.getParameter("examenClinique");
            String symptomes = request.getParameter("symptomes");
            String diagnostic = request.getParameter("diagnostic");
            String traitement = request.getParameter("traitement");
            consultationService.updateNotes(consultationId, examenClinique, symptomes, diagnostic, traitement);
            response.sendRedirect(request.getContextPath() + "/generaliste?success=Notes mises à jour");
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/generaliste?error=" + e.getMessage());
        }
    }

    private void updatePatient(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            Long patientId = Long.parseLong(request.getParameter("patientId"));
            String telephone = request.getParameter("telephone");
            String adresse = request.getParameter("adresse");
            String mutuelle = request.getParameter("mutuelle");
            String antecedents = request.getParameter("antecedents");
            String allergies = request.getParameter("allergies");
            String traitementsEnCours = request.getParameter("traitementsEnCours");
            
            patientService.updatePatientInfo(patientId, telephone, adresse, mutuelle, 
                                            antecedents, allergies, traitementsEnCours);
            response.sendRedirect(request.getContextPath() + "/generaliste/patient?id=" + patientId + "&success=Patient mis à jour");
        } catch (Exception e) {
            Long patientId = Long.parseLong(request.getParameter("patientId"));
            response.sendRedirect(request.getContextPath() + "/generaliste/patient?id=" + patientId + "&error=" + e.getMessage());
        }
    }

    private void updateConsultation(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            Long consultationId = Long.parseLong(request.getParameter("consultationId"));
            Long patientId = Long.parseLong(request.getParameter("patientId"));
            String motif = request.getParameter("motif");
            String observations = request.getParameter("observations");
            String examenClinique = request.getParameter("examenClinique");
            String symptomes = request.getParameter("symptomes");
            String diagnostic = request.getParameter("diagnostic");
            String traitement = request.getParameter("traitement");
            
            consultationService.updateConsultation(consultationId, motif, observations, 
                                                   examenClinique, symptomes, diagnostic, traitement);
            
            response.sendRedirect(request.getContextPath() + "/generaliste/patient?id=" + patientId + "&success=Consultation mise à jour");
        } catch (Exception e) {
            Long patientId = Long.parseLong(request.getParameter("patientId"));
            response.sendRedirect(request.getContextPath() + "/generaliste/patient?id=" + patientId + "&error=" + e.getMessage());
        }
    }

    private void updateVitalSigns(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            Long patientId = Long.parseLong(request.getParameter("patientId"));
            String tensionArterielle = request.getParameter("tensionArterielle");
            Integer frequenceCardiaque = request.getParameter("frequenceCardiaque") != null && !request.getParameter("frequenceCardiaque").isEmpty() 
                ? Integer.parseInt(request.getParameter("frequenceCardiaque")) : null;
            Double temperatureCorporelle = request.getParameter("temperatureCorporelle") != null && !request.getParameter("temperatureCorporelle").isEmpty() 
                ? Double.parseDouble(request.getParameter("temperatureCorporelle")) : null;
            Integer frequenceRespiratoire = request.getParameter("frequenceRespiratoire") != null && !request.getParameter("frequenceRespiratoire").isEmpty() 
                ? Integer.parseInt(request.getParameter("frequenceRespiratoire")) : null;
            Double poids = request.getParameter("poids") != null && !request.getParameter("poids").isEmpty() 
                ? Double.parseDouble(request.getParameter("poids")) : null;
            Double taille = request.getParameter("taille") != null && !request.getParameter("taille").isEmpty() 
                ? Double.parseDouble(request.getParameter("taille")) : null;
            
            com.example.newdoctorapp.Model.SignesVitaux signesVitaux = new com.example.newdoctorapp.Model.SignesVitaux();
            signesVitaux.setTensionArterielle(tensionArterielle);
            signesVitaux.setFrequenceCardiaque(frequenceCardiaque);
            signesVitaux.setTemperatureCorporelle(temperatureCorporelle);
            signesVitaux.setFrequenceRespiratoire(frequenceRespiratoire);
            signesVitaux.setPoids(poids);
            signesVitaux.setTaille(taille);
            
            patientService.updateSignesVitaux(patientId, signesVitaux);
            
            response.sendRedirect(request.getContextPath() + "/generaliste/patient?id=" + patientId + "&success=Signes vitaux mis à jour");
        } catch (Exception e) {
            Long patientId = Long.parseLong(request.getParameter("patientId"));
            response.sendRedirect(request.getContextPath() + "/generaliste/patient?id=" + patientId + "&error=" + e.getMessage());
        }
    }

    private void showPatientDetails(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Long doctorId = session != null ? (Long) session.getAttribute("userId") : null;
        Role role = session != null ? (Role) session.getAttribute("userRole") : null;
        if (doctorId == null || role != Role.MEDECIN_GENERALISTE) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/generaliste?error=Patient introuvable");
            return;
        }
        try {
            Long patientId = Long.parseLong(idParam);
            Optional<Patient> patientOpt = patientService.findPatientById(patientId);
            if (!patientOpt.isPresent()) {
                response.sendRedirect(request.getContextPath() + "/generaliste?error=Patient introuvable");
                return;
            }
            Patient patient = patientOpt.get();
            List<Consultation> consultations = consultationService.listForPatient(patientId);
            request.setAttribute("patient", patient);
            request.setAttribute("consultations", consultations);
            request.getRequestDispatcher("/generaliste-patient.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/generaliste?error=Identifiant invalide");
        }
    }

    @Override
    public void destroy() {
        if (consultationService != null) consultationService.close();
        if (patientService != null) patientService.close();
    }
}
