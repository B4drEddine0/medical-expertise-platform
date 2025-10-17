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
        String rememberMe = request.getParameter("rememberMe");

        User user = authService.login(email, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("userId", user.getId());
            session.setAttribute("userRole", user.getRole());
            session.setMaxInactiveInterval(30 * 60); // 30 minutes

            if ("on".equals(rememberMe)) {
                Cookie userCookie = new Cookie("userEmail", email);
                userCookie.setMaxAge(7 * 24 * 60 * 60); // 7 days
                response.addCookie(userCookie);
            }

            redirectToDashboard(response, user.getRole());
        } else {
            request.setAttribute("error", "Email ou mot de passe incorrect");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    private void redirectToDashboard(HttpServletResponse response, Role role) throws IOException {
        switch (role) {
            case MEDECIN_GENERALISTE:
                response.sendRedirect("generaliste");
                break;
            case MEDECIN_SPECIALISTE:
                response.sendRedirect("specialiste");
                break;
            case INFIRMIER:
                response.sendRedirect("infirmier");
                break;
            case ADMIN:
                response.sendRedirect("admin");
                break;
            default:
                response.sendRedirect("index.jsp");
        }
    }
}