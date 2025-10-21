package com.example.newdoctorapp.DAO;

import com.example.newdoctorapp.Model.Consultation;
import jakarta.persistence.*;

import java.util.List;
import java.util.Optional;

public class ConsultationDAO implements GenericDAO<Consultation, Long> {
    private final EntityManagerFactory emf;

    public ConsultationDAO() {
        this.emf = Persistence.createEntityManagerFactory("medical-platform");
    }

    @Override
    public Consultation save(Consultation entity) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(entity);
            tx.commit();
            return entity;
        } catch (Exception e) {
            if (tx != null && tx.isActive()) tx.rollback();
            throw new RuntimeException("Error saving consultation: " + e.getMessage(), e);
        } finally {
            em.close();
        }
    }

    @Override
    public Optional<Consultation> findById(Long id) {
        EntityManager em = emf.createEntityManager();
        try {
            return Optional.ofNullable(em.find(Consultation.class, id));
        } finally {
            em.close();
        }
    }

    @Override
    public List<Consultation> findAll() {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("SELECT c FROM Consultation c ORDER BY c.dateConsultation DESC", Consultation.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public Consultation update(Consultation entity) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Consultation merged = em.merge(entity);
            tx.commit();
            return merged;
        } catch (Exception e) {
            if (tx != null && tx.isActive()) tx.rollback();
            throw new RuntimeException("Error updating consultation: " + e.getMessage(), e);
        } finally {
            em.close();
        }
    }

    @Override
    public void delete(Long id) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Consultation c = em.find(Consultation.class, id);
            if (c != null) em.remove(c);
            tx.commit();
        } catch (Exception e) {
            if (tx != null && tx.isActive()) tx.rollback();
            throw new RuntimeException("Error deleting consultation: " + e.getMessage(), e);
        } finally {
            em.close();
        }
    }

    @Override
    public boolean existsById(Long id) {
        EntityManager em = emf.createEntityManager();
        try {
            Long cnt = em.createQuery("SELECT COUNT(c) FROM Consultation c WHERE c.id = :id", Long.class)
                    .setParameter("id", id)
                    .getSingleResult();
            return cnt != null && cnt > 0;
        } finally {
            em.close();
        }
    }

    public List<Consultation> findByMedecinId(Long medecinId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("SELECT c FROM Consultation c WHERE c.medecin.id = :mid ORDER BY c.dateConsultation DESC", Consultation.class)
                    .setParameter("mid", medecinId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Consultation> findByPatientId(Long patientId) {
        EntityManager em = emf.createEntityManager();
        try {
            return em.createQuery("SELECT c FROM Consultation c WHERE c.patient.id = :pid ORDER BY c.dateConsultation DESC", Consultation.class)
                    .setParameter("pid", patientId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public void close() {
        if (emf != null && emf.isOpen()) emf.close();
    }
}
