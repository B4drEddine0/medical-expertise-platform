package com.example.newdoctorapp.Service;

import com.example.newdoctorapp.DAO.UserDAO;
import com.example.newdoctorapp.Model.User;
import jakarta.persistence.NoResultException;
import java.time.LocalDateTime;

public class AuthenticationService {
    private final UserDAO userDAO;

    public AuthenticationService() {
        this.userDAO = new UserDAO();
    }

    public User login(String email, String password) {
        try {
            User user = userDAO.findByEmail(email);
            if (user != null && user.checkPassword(password)) {
                user.setLastLogin(LocalDateTime.now());
                userDAO.update(user);
                return user;
            }
            return null;
        } catch (NoResultException e) {
            return null;
        }
    }

    public boolean isEmailAvailable(String email) {
        return userDAO.findByEmail(email) == null;
    }

    public void logout(User user) {

    }
}