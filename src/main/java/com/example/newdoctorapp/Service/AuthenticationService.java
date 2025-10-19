package com.example.newdoctorapp.Service;

import com.example.newdoctorapp.DAO.UserDAO;
import com.example.newdoctorapp.Model.User;
import org.mindrot.jbcrypt.BCrypt;

import java.util.Optional;

public class AuthenticationService {
    private final UserDAO userDAO;

    public AuthenticationService() {
        this.userDAO = new UserDAO();
    }

    public User authenticate(String email, String password) {
        Optional<User> userOpt = userDAO.findByEmail(email);

        if (!userOpt.isPresent()) {
            return null;
        }

        User user = userOpt.get();


        if (BCrypt.checkpw(password, user.getPassword())) {
            return user;
        }

        return null;
    }

    public User register(User user) {
        if (userDAO.existsByEmail(user.getEmail())) {
            throw new RuntimeException("Email already exists");
        }

        // Hash the password before saving
        String hashedPassword = BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());
        user.setPassword(hashedPassword);

        return userDAO.save(user);
    }

    public void close() {
        userDAO.close();
    }
}