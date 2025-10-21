package com.example.newdoctorapp.DAO;

import com.example.newdoctorapp.Model.Patient;
import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

public class PatientDAO implements GenericDAO<Patient, Long> {
    private EntityManagerFactory emf;

    public PatientDAO() {
        this.emf = Persistence.createEntityManagerFactory("medical-platform");
    }

    @Override
    public Patient save(Patient entity) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction transaction = null;
        try {
            transaction = em.getTransaction();
            transaction.begin();
            em.persist(entity);
            transaction.commit();
            return entity;
        } catch (Exception e) {
            if (transaction != null && transaction.isActive()) {
                transaction.rollback();
            }
            throw new RuntimeException("Error saving patient: " + e.getMessage(), e);
        } finally {
            em.close();
        }
    }

    @Override
    public Optional<Patient> findById(Long id) {
        EntityManager em = emf.createEntityManager();
        try {
            Patient patient = em.find(Patient.class, id);
            return Optional.ofNullable(patient);
        } catch (Exception e) {
            throw new RuntimeException("Error finding patient by id: " + e.getMessage(), e);
        } finally {
            em.close();
        }
    }

    @Override
    public List<Patient> findAll() {
        EntityManager em = emf.createEntityManager();
        try {
            TypedQuery<Patient> query = em.createQuery("SELECT p FROM Patient p ORDER BY p.heureArrivee DESC", Patient.class);
            return query.getResultList();
        } catch (Exception e) {
            throw new RuntimeException("Error finding all patients: " + e.getMessage(), e);
        } finally {
            em.close();
        }
    }

    @Override
    public Patient update(Patient entity) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction transaction = null;
        try {
            transaction = em.getTransaction();
            transaction.begin();
            Patient updated = em.merge(entity);
            transaction.commit();
            return updated;
        } catch (Exception e) {
            if (transaction != null && transaction.isActive()) {
                transaction.rollback();
            }
            throw new RuntimeException("Error updating patient: " + e.getMessage(), e);
        } finally {
            em.close();
        }
    }

    @Override
    public void delete(Long id) {
        EntityManager em = emf.createEntityManager();
        EntityTransaction transaction = null;
        try {
            transaction = em.getTransaction();
            transaction.begin();
            Patient patient = em.find(Patient.class, id);
            if (patient != null) {
                em.remove(patient);
            }
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null && transaction.isActive()) {
                transaction.rollback();
            }
            throw new RuntimeException("Error deleting patient: " + e.getMessage(), e);
        } finally {
            em.close();
        }
    }

    @Override
    public boolean existsById(Long id) {
        EntityManager em = emf.createEntityManager();
        try {
            Long count = em.createQuery(
                "SELECT COUNT(p) FROM Patient p WHERE p.id = :id", Long.class)
                .setParameter("id", id)
                .getSingleResult();
            return count != null && count > 0;
        } catch (Exception e) {
            throw new RuntimeException("Error checking patient existence: " + e.getMessage(), e);
        } finally {
            em.close();
        }
    }

    public Optional<Patient> findByNumeroSecuriteSociale(String numeroSecuriteSociale) {
        EntityManager em = emf.createEntityManager();
        try {
            TypedQuery<Patient> query = em.createQuery(
                "SELECT p FROM Patient p WHERE p.numeroSecuriteSociale = :numero", Patient.class);
            query.setParameter("numero", numeroSecuriteSociale);
            List<Patient> results = query.getResultList();
            return results.isEmpty() ? Optional.empty() : Optional.of(results.get(0));
        } catch (Exception e) {
            throw new RuntimeException("Error finding patient by numero: " + e.getMessage(), e);
        } finally {
            em.close();
        }
    }

    public List<Patient> findPatientsInQueue() {
        EntityManager em = emf.createEntityManager();
        try {
            TypedQuery<Patient> query = em.createQuery(
                "SELECT p FROM Patient p WHERE p.enFileAttente = true ORDER BY p.heureArrivee ASC", Patient.class);
            return query.getResultList();
        } catch (Exception e) {
            throw new RuntimeException("Error finding patients in queue: " + e.getMessage(), e);
        } finally {
            em.close();
        }
    }

    public List<Patient> findPatientsByDate(LocalDate date) {
        EntityManager em = emf.createEntityManager();
        try {
            LocalDateTime startOfDay = date.atStartOfDay();
            LocalDateTime endOfDay = date.plusDays(1).atStartOfDay();

            TypedQuery<Patient> query = em.createQuery(
                "SELECT p FROM Patient p WHERE p.heureArrivee >= :start AND p.heureArrivee < :end ORDER BY p.heureArrivee ASC",
                Patient.class);
            query.setParameter("start", startOfDay);
            query.setParameter("end", endOfDay);
            return query.getResultList();
        } catch (Exception e) {
            throw new RuntimeException("Error finding patients by date: " + e.getMessage(), e);
        } finally {
            em.close();
        }
    }

    public void close() {
        if (emf != null && emf.isOpen()) {
            emf.close();
        }
    }
}

