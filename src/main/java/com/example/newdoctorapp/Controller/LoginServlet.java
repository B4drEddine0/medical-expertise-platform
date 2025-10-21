package com.example.newdoctorapp.Controller;

import com.example.newdoctorapp.Model.Role;
import com.example.newdoctorapp.Model.User;
import com.example.newdoctorapp.Service.AuthenticationService;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {
    private AuthenticationService authService;

    @Override
    public void init() {
        authService = new AuthenticationService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String success = request.getParameter("success");
        if ("registered".equals(success)) {
            request.setAttribute("success", "Inscription réussie! Veuillez vous connecter.");
        }
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            User user = authService.authenticate(email, password);

            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                session.setAttribute("userId", user.getId());
                session.setAttribute("userRole", user.getRole());
                session.setMaxInactiveInterval(30 * 60);

                redirectToDashboard(response, user.getRole(), request);
            } else {
                request.setAttribute("error", "Email ou mot de passe incorrect");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("error", "Erreur lors de la connexion: " + e.getMessage());
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    private void redirectToDashboard(HttpServletResponse response, Role role, HttpServletRequest request) throws IOException {
        String contextPath = request.getContextPath();
        switch (role) {
            case MEDECIN_GENERALISTE:
                response.sendRedirect(contextPath + "/generaliste");
                break;
            case MEDECIN_SPECIALISTE:
                response.sendRedirect(contextPath + "/specialiste");
                break;
            case INFIRMIER:
                response.sendRedirect(contextPath + "/infirmier");
                break;
            case ADMIN:
                response.sendRedirect(contextPath + "/admin");
                break;
            default:
                response.sendRedirect(contextPath + "/index.jsp");
        }
    }
}