# 🏥 Medical Expertise Platform

Plateforme web de télé-expertise médicale permettant de coordonner infirmiers, médecins généralistes et spécialistes pour optimiser le parcours patient et faciliter la demande d'avis spécialisé à distance.

## 🎯 Objectifs du projet

- Digitaliser l'accueil et l'enregistrement des patients par le rôle Infirmier.
- Permettre au Médecin généraliste de créer des consultations, décider de la prise en charge, et demander une télé-expertise.
- Offrir aux Médecins spécialistes une interface pour configurer leur profil, gérer leurs créneaux, consulter et répondre aux demandes d'expertise.
- Calculer le coût total de la prise en charge (consultation + expertise + actes techniques).

## 🧩 Architecture et stack technique

- **Langage** : Java 17
- **Build** : Maven (`pom.xml` à la racine)
- **Serveur d'application** : Tomcat ou équivalent compatible Jakarta EE.
- **Back-end** :
  - Servlets Jakarta EE (contrôleurs HTTP, gestion de session pour l'authentification stateful).
  - JPA / Hibernate pour la persistance (config dans `src/main/resources/META-INF`).
- **Front-end** :
  - JSP + JSTL dans `src/main/webapp` (vues, formulaires, affichage listes, files d'attente, etc.).
- **Sécurité** :
  - Sessions HTTP pour gérer les rôles (Infirmier, Généraliste, Spécialiste).
  - Hashage des mots de passe avec bcrypt.
  - Protection CSRF (token en session + champ caché dans les formulaires).
- **Tests** :
  - JUnit / Mockito (présents sous `src/test/java`).

> Le package applicatif principal est `com.example.newdoctorapp` sous `src/main/java`.

## 👥 Rôles et fonctionnalités

### Infirmier

- Accueillir et enregistrer un patient :
  - Recherche du patient existant par numéro de sécurité sociale.
  - Si trouvé : affichage des informations et saisie des nouveaux signes vitaux, ajout en file d'attente.
  - Si nouveau : création du dossier avec identité, NSS, contacts, signes vitaux, puis ajout automatique à la file d'attente.
- Voir la liste des patients du jour, triés par heure d'arrivée (ancien → récent), avec filtrage par date via Stream API.

### Médecin généraliste

- Créer une consultation :
  - Sélection d'un patient de la file d'attente.
  - Saisie du motif, des observations cliniques et des symptômes.
  - Coût de consultation fixe : **150 DH**.
- Prise en charge directe :
  - Saisie du diagnostic et des prescriptions.
  - Clôture de la consultation (statut `TERMINEE`).
- Demander une télé-expertise :
  - Choix de la spécialité (cardiologie, pneumologie, dermatologie, neurologie, etc.).
  - Filtrage des spécialistes par spécialité et tarif via Stream API.
  - Sélection d'un créneau disponible dans les créneaux prédéfinis du spécialiste.
  - Saisie de la question, ajout de données / analyses, définition du niveau de priorité (URGENTE / NORMALE / NON URGENTE).
  - La consultation passe au statut `EN_ATTENTE_AVIS_SPECIALISTE`.
- Voir le coût total :
  - Consultation (150 DH) + tarif de l'expertise + actes techniques médicaux.
  - Calcul fonctionnel réalisé avec lambdas (`map().sum()`).

### Médecin spécialiste

- Configurer son profil :
  - Spécialité médicale.
  - Tarif d'expertise.
  - Durée fixe de consultation (30 minutes).
- Gérer ses créneaux :
  - Créneaux prédéfinis (09h00–09h30, 09h30–10h00, …, 11h30–12h00).
  - Mise à jour automatique :
    - Réservé → indisponible.
    - Passé → archivé.
    - Annulation → créneau de nouveau disponible.
- Gérer les demandes d'expertise :
  - Liste filtrable par statut (`EN_ATTENTE`, `TERMINEE`) et par priorité via Stream API.
  - Accès aux détails du patient, à la consultation et à la question posée.
  - Rédaction de l'avis médical et des recommandations, puis marquage de la demande comme terminée.

### Actes techniques médicaux

Actes pris en charge dans le calcul du coût total (sélectionnés dans la consultation ou la demande d'expertise) :

- Radiographie  
- Échographie  
- IRM  
- Électrocardiogramme  
- Actes dermatologiques (laser)  
- Fond d'œil  
- Analyse de sang  
- Analyse d'urine  

Chaque acte possède un tarif unitaire configurable côté modèle/données, agrégé dans le calcul final.

## 🔐 Authentification et autorisation

- Formulaire de login simple (email / mot de passe ou identifiant) avec redirection selon le rôle.
- Authentification stateful via `HttpSession` :
  - Stockage de l'utilisateur connecté et de son rôle (INFERMIER, GENERALISTE, SPECIALISTE).
  - Filtrage des routes sensibles par rôle (filtres/servlets).
- Mots de passe hashés avec bcrypt pour respecter les bonnes pratiques de sécurité.
- Protection CSRF via token stocké en session et vérifié dans chaque POST.

## 🗂 Structure du projet

Structure générale du repo :

```
medical-expertise-platform/
├── pom.xml
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/example/newdoctorapp/   # Entités JPA, services, servlets, utils sécurité…
│   │   ├── resources/
│   │   │   └── META-INF/                   # persistence.xml, config Hibernate/JPA
│   │   └── webapp/                         # JSP, ressources statiques, WEB-INF, etc.
│   └── test/
│       └── java/                           # Tests JUnit/Mockito
```

## 🚀 Lancer l'application

1. Cloner le dépôt :
   ```bash
   git clone https://github.com/B4drEddine0/medical-expertise-platform.git
   cd medical-expertise-platform
   ```

2. Importer le projet Maven dans ton IDE (IntelliJ, Eclipse, VS Code + extensions).

3. Configurer la base de données dans la configuration JPA/Hibernate (URL, user, password dans `persistence.xml`).

4. Générer le schéma via JPA/Hibernate (ou exécuter les scripts SQL si fournis).

5. Déployer le war ou configurer un artefact sur Tomcat (ou autre serveur Jakarta EE compatible).

6. Démarrer le serveur, puis accéder à l'application depuis un navigateur :
   ```
   http://localhost:8080/medical-expertise-platform
   ```

Selon l'option retenue pour le staff, les comptes Infirmier/Généraliste/Spécialiste peuvent être créés soit par scripts SQL, soit par une interface d'administration dédiée.

## ✅ État d'avancement (fonctionnel)

- Base du domaine métier (patients, consultations, spécialistes, créneaux, demandes d'expertise) implémentée via entités JPA.
- Fonctions principales de création / gestion de consultations déjà présentes.
- Authentification basée sur les rôles en place.
- Intégration Maven, structure Jakarta EE (Servlet/JSP) et configuration de base Hibernate opérationnelles.

## 📋 Cahier de charge

Ce projet a été réalisé selon le cahier de charge complet disponible fourni, qui détaille :
- Le contexte médical et les processus de télé-expertise.
- Les exigences fonctionnelles par rôle (Infirmier, Généraliste, Spécialiste).
- Les exigences techniques (Java, Maven, Jakarta EE, JPA/Hibernate, Servlet/JSP, sécurité, tests).

---

**Auteur** : B4drEddine0  
**Dernière mise à jour** : Décembre 2025
