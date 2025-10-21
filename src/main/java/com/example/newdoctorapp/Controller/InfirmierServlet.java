package com.example.newdoctorapp.Controller;

import com.example.newdoctorapp.Model.Patient;
import com.example.newdoctorapp.Model.SignesVitaux;
import com.example.newdoctorapp.Service.PatientService;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@WebServlet(name = "InfirmierServlet", urlPatterns = {"/infirmier/*"})
public class InfirmierServlet extends HttpServlet {
    private PatientService patientService;

    @Override
    public void init() {
        patientService = new PatientService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();

        if (pathInfo == null || pathInfo.equals("/")) {
            showDashboard(request, response);
        } else if (pathInfo.equals("/patients")) {
            listPatients(request, response);
        } else if (pathInfo.equals("/add")) {
            showAddPatientForm(request, response);
        } else if (pathInfo.equals("/edit")) {
            showEditPatientForm(request, response);
        } else if (pathInfo.equals("/search")) {
            searchPatients(request, response);
        } else if (pathInfo.equals("/queue")) {
            showQueue(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();

        if (pathInfo == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        switch (pathInfo) {
            case "/add":
                addPatient(request, response);
                break;
            case "/update":
                updatePatient(request, response);
                break;
            case "/update-vitals":
                updateVitalSigns(request, response);
                break;
            case "/add-to-queue":
                addToQueue(request, response);
                break;
            case "/remove-from-queue":
                removeFromQueue(request, response);
                break;
            case "/delete":
                deletePatient(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void showDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Patient> todayPatients = patientService.getTodayPatients();
        List<Patient> queuePatients = patientService.getPatientsInQueue();

        request.setAttribute("todayPatients", todayPatients);
        request.setAttribute("queuePatients", queuePatients);
        request.setAttribute("todayCount", todayPatients.size());
        request.setAttribute("queueCount", queuePatients.size());

        request.getRequestDispatcher("/infirmier.jsp").forward(request, response);
    }

    private void listPatients(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Patient> patients = patientService.getAllPatients();
        request.setAttribute("patients", patients);
        request.getRequestDispatcher("/WEB-INF/views/infirmier/patients-list.jsp").forward(request, response);
    }

    private void showAddPatientForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/infirmier/add-patient.jsp").forward(request, response);
    }

    private void showEditPatientForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");

        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/infirmier/patients");
            return;
        }

        try {
            Long patientId = Long.parseLong(idParam);
            Optional<Patient> patientOpt = patientService.findPatientById(patientId);

            if (patientOpt.isPresent()) {
                request.setAttribute("patient", patientOpt.get());
                request.getRequestDispatcher("/WEB-INF/views/infirmier/edit-patient.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Patient introuvable");
                response.sendRedirect(request.getContextPath() + "/infirmier/patients");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/infirmier/patients");
        }
    }

    private void addPatient(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String nom = request.getParameter("nom");
            String prenom = request.getParameter("prenom");
            String dateNaissance = request.getParameter("dateNaissance");
            String numeroSecuriteSociale = request.getParameter("numeroSecuriteSociale");
            String telephone = request.getParameter("telephone");
            String adresse = request.getParameter("adresse");
            String mutuelle = request.getParameter("mutuelle");
            String antecedents = request.getParameter("antecedents");
            String allergies = request.getParameter("allergies");
            String traitementsEnCours = request.getParameter("traitementsEnCours");

            SignesVitaux signesVitaux = new SignesVitaux(
                request.getParameter("tensionArterielle"),
                parseInteger(request.getParameter("frequenceCardiaque")),
                parseDouble(request.getParameter("temperatureCorporelle")),
                parseInteger(request.getParameter("frequenceRespiratoire")),
                parseDouble(request.getParameter("poids")),
                parseDouble(request.getParameter("taille"))
            );

            Patient patient = patientService.registerNewPatient(
                nom, prenom, dateNaissance, numeroSecuriteSociale,
                telephone, adresse, mutuelle, antecedents,
                allergies, traitementsEnCours, signesVitaux
            );

            String addToQueue = request.getParameter("addToQueue");
            if ("true".equals(addToQueue)) {
                patientService.addToQueue(patient.getId());
            }

            response.sendRedirect(request.getContextPath() + "/infirmier?success=Patient ajouté avec succès");
        } catch (RuntimeException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/infirmier/add-patient.jsp").forward(request, response);
        }
    }

    private void updatePatient(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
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

            response.sendRedirect(request.getContextPath() + "/infirmier?success=Patient modifié avec succès");
        } catch (RuntimeException e) {
            request.setAttribute("error", e.getMessage());
            showEditPatientForm(request, response);
        }
    }

    private void updateVitalSigns(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            Long patientId = Long.parseLong(request.getParameter("patientId"));

            SignesVitaux signesVitaux = new SignesVitaux(
                request.getParameter("tensionArterielle"),
                parseInteger(request.getParameter("frequenceCardiaque")),
                parseDouble(request.getParameter("temperatureCorporelle")),
                parseInteger(request.getParameter("frequenceRespiratoire")),
                parseDouble(request.getParameter("poids")),
                parseDouble(request.getParameter("taille"))
            );

            patientService.updateSignesVitaux(patientId, signesVitaux);

            response.sendRedirect(request.getContextPath() + "/infirmier?success=Signes vitaux mis à jour");
        } catch (RuntimeException e) {
            request.setAttribute("error", e.getMessage());
            response.sendRedirect(request.getContextPath() + "/infirmier?error=" + e.getMessage());
        }
    }

    private void addToQueue(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        try {
            Long patientId = Long.parseLong(request.getParameter("patientId"));
            patientService.addToQueue(patientId);
            response.sendRedirect(request.getContextPath() + "/infirmier?success=Patient ajouté à la file d'attente");
        } catch (RuntimeException e) {
            response.sendRedirect(request.getContextPath() + "/infirmier?error=" + e.getMessage());
        }
    }

    private void removeFromQueue(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        try {
            Long patientId = Long.parseLong(request.getParameter("patientId"));
            patientService.removeFromQueue(patientId);
            response.sendRedirect(request.getContextPath() + "/infirmier?success=Patient retiré de la file d'attente");
        } catch (RuntimeException e) {
            response.sendRedirect(request.getContextPath() + "/infirmier?error=" + e.getMessage());
        }
    }

    private void deletePatient(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        try {
            Long patientId = Long.parseLong(request.getParameter("patientId"));
            patientService.deletePatient(patientId);
            response.sendRedirect(request.getContextPath() + "/infirmier/patients?success=Patient supprimé");
        } catch (RuntimeException e) {
            response.sendRedirect(request.getContextPath() + "/infirmier/patients?error=" + e.getMessage());
        }
    }

    private void searchPatients(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String searchTerm = request.getParameter("q");
        List<Patient> patients;

        if (searchTerm != null && !searchTerm.trim().isEmpty()) {
            patients = patientService.searchPatients(searchTerm);
        } else {
            patients = patientService.getAllPatients();
        }

        request.setAttribute("patients", patients);
        request.setAttribute("searchTerm", searchTerm);
        request.getRequestDispatcher("/WEB-INF/views/infirmier/patients-list.jsp").forward(request, response);
    }

    private void showQueue(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Patient> queuePatients = patientService.getPatientsInQueue();
        request.setAttribute("queuePatients", queuePatients);
        request.getRequestDispatcher("/WEB-INF/views/infirmier/queue.jsp").forward(request, response);
    }

    private Integer parseInteger(String value) {
        try {
            return (value != null && !value.trim().isEmpty()) ? Integer.parseInt(value) : null;
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private Double parseDouble(String value) {
        try {
            return (value != null && !value.trim().isEmpty()) ? Double.parseDouble(value) : null;
        } catch (NumberFormatException e) {
            return null;
        }
    }

    @Override
    public void destroy() {
        if (patientService != null) {
            patientService.close();
        }
    }
}

