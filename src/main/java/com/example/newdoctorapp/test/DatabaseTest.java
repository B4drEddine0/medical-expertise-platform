package com.example.newdoctorapp.test;

import com.example.newdoctorapp.Model.*;
import com.example.newdoctorapp.utils.EmfUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

public class DatabaseTest {
    public static void main(String[] args) {
        EntityManager em = EmfUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();

        try {
            tx.begin();

            // Create MedecinSpecialiste (extends User)
            MedecinSpecialiste specialiste = new MedecinSpecialiste();
            specialiste.setNom("Alami");
            specialiste.setPrenom("Ahmed");
            specialiste.setEmail("ahmed.alami@hospital.ma");
            specialiste.setPassword("test123");
            specialiste.setSpecialite(MedecinSpecialiste.Specialite.CARDIOLOGIE);
            specialiste.setTarifConsultation(300.0f);
            specialiste.setDureeMoyenneConsultation(30);
            em.persist(specialiste);

            // Create MedecinGeneraliste
            MedecinGeneraliste generaliste = new MedecinGeneraliste();
            generaliste.setNom("Benjelloun");
            generaliste.setPrenom("Fatima");
            generaliste.setEmail("fatima.benjelloun@hospital.ma");
            generaliste.setPassword("test123");
            generaliste.setTarifConsultation(200.0f);
            generaliste.setDureeMoyenneConsultation(20);
            em.persist(generaliste);

            // Create Infirmier
            Infirmier infirmier = new Infirmier();
            infirmier.setNom("Tazi");
            infirmier.setPrenom("Mohammed");
            infirmier.setEmail("mohammed.tazi@hospital.ma");
            infirmier.setPassword("test123");
            infirmier.setService("Urgences");
            em.persist(infirmier);

            // Create Admin
            User admin = new User();
            admin.setNom("Admin");
            admin.setPrenom("System");
            admin.setEmail("admin@hospital.ma");
            admin.setPassword("admin123");
            admin.setRole(Role.ADMIN);
            em.persist(admin);

            tx.commit();
            System.out.println("Tables created and test data inserted successfully");

        } catch (Exception e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            e.printStackTrace();
        } finally {
            em.close();
            EmfUtil.close();
        }
    }
}