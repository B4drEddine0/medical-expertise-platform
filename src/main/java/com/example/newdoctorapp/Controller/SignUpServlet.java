package com.example.newdoctorapp.Controller;

import com.example.newdoctorapp.Model.Role;
import com.example.newdoctorapp.Model.User;
import com.example.newdoctorapp.Service.AuthenticationService;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "SignUpServlet", urlPatterns = {"/signup"})
public class SignUpServlet extends HttpServlet {
    private AuthenticationService authService;

    @Override
    public void init() {
        authService = new AuthenticationService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("signup.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String roleStr = request.getParameter("role");
        String specialiteStr = request.getParameter("specialite");

        try {
            Role role = Role.valueOf(roleStr);

            // Create appropriate user object based on role
            User user;
            switch (role) {
                case MEDECIN_GENERALISTE:
                    user = new com.example.newdoctorapp.Model.MedecinGeneraliste();
                    break;
                case MEDECIN_SPECIALISTE:
                    user = new com.example.newdoctorapp.Model.MedecinSpecialiste();
                    if (specialiteStr != null && !specialiteStr.isEmpty()) {
                        // Convert String to Specialite enum
                        com.example.newdoctorapp.Model.MedecinSpecialiste.Specialite specialite =
                            com.example.newdoctorapp.Model.MedecinSpecialiste.Specialite.valueOf(specialiteStr);
                        ((com.example.newdoctorapp.Model.MedecinSpecialiste) user).setSpecialite(specialite);
                    }
                    break;
                case INFIRMIER:
                    user = new com.example.newdoctorapp.Model.Infirmier();
                    break;
                default:
                    throw new IllegalArgumentException("Invalid role");
            }

            // Set common user properties
            user.setNom(nom);
            user.setPrenom(prenom);
            user.setEmail(email);
            user.setPassword(password);
            user.setRole(role);

            // Register the user (password will be hashed in AuthenticationService)
            User registeredUser = authService.register(user);

            HttpSession session = request.getSession();
            session.setAttribute("user", registeredUser);
            session.setAttribute("userId", registeredUser.getId());
            session.setAttribute("userRole", registeredUser.getRole());

            response.sendRedirect(request.getContextPath() + "/login.jsp?success=registered");
        } catch (IllegalArgumentException e) {
            request.setAttribute("error", "Rôle ou spécialité invalide");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        } catch (RuntimeException e) {
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Erreur lors de l'inscription: " + e.getMessage());
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        }
    }
}