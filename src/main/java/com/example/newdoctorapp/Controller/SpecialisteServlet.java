package com.example.newdoctorapp.Controller;

import com.example.newdoctorapp.Model.Consultation;
import com.example.newdoctorapp.Model.Role;
import com.example.newdoctorapp.Model.StatutConsultation;
import com.example.newdoctorapp.Service.ConsultationService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SpecialisteServlet", urlPatterns = {"/specialiste", "/specialiste/*"})
public class SpecialisteServlet extends HttpServlet {
    private ConsultationService consultationService;

    @Override
    public void init() {
        consultationService = new ConsultationService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();
        if (path == null || "/".equals(path) || "/dashboard".equals(path)) {
            showDashboard(request, response);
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
            case "/change-status":
                changeStatus(request, response);
                break;
            case "/update-notes":
                updateNotes(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void showDashboard(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Long doctorId = session != null ? (Long) session.getAttribute("userId") : null;
        Role role = session != null ? (Role) session.getAttribute("userRole") : null;
        if (doctorId == null || role != Role.MEDECIN_SPECIALISTE) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        List<Consultation> myConsultations = consultationService.listForDoctor(doctorId);
        request.setAttribute("myConsultations", myConsultations);
        request.getRequestDispatcher("/specialiste.jsp").forward(request, response);
    }

    private void changeStatus(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            Long consultationId = Long.parseLong(request.getParameter("consultationId"));
            StatutConsultation statut = StatutConsultation.valueOf(request.getParameter("statut"));
            consultationService.changeStatus(consultationId, statut);
            response.sendRedirect(request.getContextPath() + "/specialiste?success=Statut mis à jour");
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/specialiste?error=" + e.getMessage());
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
            response.sendRedirect(request.getContextPath() + "/specialiste?success=Notes mises à jour");
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/specialiste?error=" + e.getMessage());
        }
    }

    @Override
    public void destroy() {
        if (consultationService != null) consultationService.close();
    }
}
