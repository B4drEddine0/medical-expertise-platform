package com.example.newdoctorapp.Controller;

import com.example.newdoctorapp.Model.*;
import com.example.newdoctorapp.Service.AuthenticationService;
import com.example.newdoctorapp.DAO.UserDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "SignUpServlet", urlPatterns = {"/signup"})
public class SignUpServlet extends HttpServlet {
    private AuthenticationService authService;
    private UserDAO userDAO;

    @Override
    public void init() {
        authService = new AuthenticationService();
        userDAO = new UserDAO();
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
        String confirmPassword = request.getParameter("confirmPassword");
        String roleStr = request.getParameter("role");
        String specialite = request.getParameter("specialite");


        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Les mots de passe ne correspondent pas");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        if (!authService.isEmailAvailable(email)) {
            request.setAttribute("error", "Cet email est déjà utilisé");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
            return;
        }

        try {
            Role role = Role.valueOf(roleStr);
            User user = createUserByRole(role, nom, prenom, email, specialite);
            user.setPassword(password);
            user.setRole(role);

            userDAO.save(user);

            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("userId", user.getId());
            session.setAttribute("userRole", user.getRole());

            response.sendRedirect("login?success=registered");
        } catch (Exception e) {
            request.setAttribute("error", "Erreur lors de l'inscription: " + e.getMessage());
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        }
    }

    private User createUserByRole(Role role, String nom, String prenom, String email, String specialite) {
        switch (role) {
            case MEDECIN_GENERALISTE:
                MedecinGeneraliste generaliste = new MedecinGeneraliste();
                generaliste.setNom(nom);
                generaliste.setPrenom(prenom);
                generaliste.setEmail(email);
                return generaliste;

            case MEDECIN_SPECIALISTE:
                MedecinSpecialiste specialiste1 = new MedecinSpecialiste();
                specialiste1.setNom(nom);
                specialiste1.setPrenom(prenom);
                specialiste1.setEmail(email);
                if (specialite != null && !specialite.isEmpty()) {
                    try {
                        specialiste1.setSpecialite(MedecinSpecialiste.Specialite.valueOf(specialite.toUpperCase()));
                    } catch (IllegalArgumentException e) {
                        // Invalid specialite value, leave as null
                    }
                }
                return specialiste1;

            case INFIRMIER:
                Infirmier infirmier = new Infirmier();
                infirmier.setNom(nom);
                infirmier.setPrenom(prenom);
                infirmier.setEmail(email);
                return infirmier;

            case ADMIN:
                User admin = new User() {
                    @Override
                    public String toString() {
                        return "Admin: " + getNom() + " " + getPrenom();
                    }
                };
                admin.setNom(nom);
                admin.setPrenom(prenom);
                admin.setEmail(email);
                return admin;

            default:
                throw new IllegalArgumentException("Rôle invalide: " + role);
        }
    }
}