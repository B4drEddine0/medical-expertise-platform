<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription - Medical Platform</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 50%, #7e22ce 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            position: relative;
            overflow: hidden;
        }

        body::before {
            content: '';
            position: absolute;
            width: 100%;
            height: 100%;
            background-image: url('https://images.unsplash.com/photo-1631217868264-e5b90bb7e133?w=1920');
            background-size: cover;
            background-position: center;
            opacity: 0.08;
            z-index: 0;
        }

        .signup-wrapper {
            display: grid;
            grid-template-columns: 1fr 1fr;
            max-width: 1100px;
            width: 100%;
            background: rgba(255, 255, 255, 0.98);
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 0 30px 80px rgba(0, 0, 0, 0.4);
            position: relative;
            z-index: 1;
            animation: fadeInScale 0.6s cubic-bezier(0.34, 1.56, 0.64, 1);
        }

        @keyframes fadeInScale {
            from {
                opacity: 0;
                transform: scale(0.9) translateY(30px);
            }
            to {
                opacity: 1;
                transform: scale(1) translateY(0);
            }
        }

        .signup-visual {
            background: linear-gradient(135deg, #1e40af 0%, #3b82f6 50%, #8b5cf6 100%);
            padding: 60px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: white;
            position: relative;
            overflow: hidden;
        }

        .signup-visual::before {
            content: '';
            position: absolute;
            width: 400px;
            height: 400px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            top: -200px;
            right: -200px;
        }

        .signup-visual::after {
            content: '';
            position: absolute;
            width: 300px;
            height: 300px;
            background: rgba(255, 255, 255, 0.08);
            border-radius: 50%;
            bottom: -150px;
            left: -150px;
        }

        .visual-content {
            position: relative;
            z-index: 1;
            text-align: center;
        }

        .medical-icon {
            width: 120px;
            height: 120px;
            background: rgba(255, 255, 255, 0.15);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            backdrop-filter: blur(10px);
            border: 3px solid rgba(255, 255, 255, 0.3);
            font-size: 60px;
        }

        .visual-content h2 {
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 16px;
            line-height: 1.2;
        }

        .visual-content p {
            font-size: 16px;
            opacity: 0.95;
            line-height: 1.6;
            max-width: 320px;
            margin: 0 auto;
        }

        .features {
            margin-top: 40px;
            text-align: left;
        }

        .feature-item {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 20px;
        }

        .feature-icon {
            width: 40px;
            height: 40px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            flex-shrink: 0;
        }

        .signup-form-section {
            padding: 50px 45px;
            overflow-y: auto;
            max-height: 700px;
        }

        .form-header {
            margin-bottom: 35px;
        }

        .form-header h1 {
            font-size: 28px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 8px;
        }

        .form-header p {
            color: #64748b;
            font-size: 15px;
        }

        .alert {
            padding: 14px 18px;
            border-radius: 12px;
            margin-bottom: 25px;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 12px;
            background: #fee2e2;
            color: #991b1b;
            border: 1px solid #fecaca;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
            margin-bottom: 18px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #334155;
            font-weight: 600;
            font-size: 14px;
        }

        .required {
            color: #dc2626;
        }

        .input-wrapper input,
        .input-wrapper select {
            width: 100%;
            padding: 13px 16px;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            font-size: 15px;
            transition: all 0.3s ease;
            background: #f8fafc;
            color: #1e293b;
        }

        .input-wrapper input:focus,
        .input-wrapper select:focus {
            outline: none;
            border-color: #3b82f6;
            background: white;
            box-shadow: 0 0 0 4px rgba(59, 130, 246, 0.1);
        }

        .input-wrapper select {
            cursor: pointer;
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='14' height='14' viewBox='0 0 24 24' fill='none' stroke='%23334155' stroke-width='2'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 16px center;
            padding-right: 45px;
        }

        .specialite-group {
            display: none;
            animation: slideDown 0.3s ease;
        }

        .specialite-group.show {
            display: block;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .btn-signup {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #1e40af 0%, #3b82f6 50%, #8b5cf6 100%);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
            box-shadow: 0 4px 15px rgba(59, 130, 246, 0.3);
        }

        .btn-signup:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(59, 130, 246, 0.4);
        }

        .btn-signup:active {
            transform: translateY(0);
        }

        .login-link {
            text-align: center;
            margin-top: 25px;
            padding-top: 25px;
            border-top: 1px solid #e2e8f0;
            font-size: 14px;
            color: #64748b;
        }

        .login-link a {
            color: #3b82f6;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .login-link a:hover {
            color: #1e40af;
            text-decoration: underline;
        }

        @media (max-width: 968px) {
            .signup-wrapper {
                grid-template-columns: 1fr;
            }

            .signup-visual {
                padding: 40px 30px;
            }

            .medical-icon {
                width: 100px;
                height: 100px;
                font-size: 50px;
            }

            .visual-content h2 {
                font-size: 26px;
            }

            .features {
                display: none;
            }
        }

        @media (max-width: 600px) {
            .form-row {
                grid-template-columns: 1fr;
            }

            .signup-wrapper {
                border-radius: 0;
            }

            .signup-form-section {
                padding: 35px 25px;
            }
        }

        /* Custom scrollbar */
        .signup-form-section::-webkit-scrollbar {
            width: 8px;
        }

        .signup-form-section::-webkit-scrollbar-track {
            background: #f1f5f9;
        }

        .signup-form-section::-webkit-scrollbar-thumb {
            background: #cbd5e1;
            border-radius: 4px;
        }

        .signup-form-section::-webkit-scrollbar-thumb:hover {
            background: #94a3b8;
        }
    </style>
</head>
<body>
    <div class="signup-wrapper">
        <div class="signup-visual">
            <div class="visual-content">
                <div class="medical-icon">
                    🏥
                </div>
                <h2>Rejoignez Notre Plateforme Médicale</h2>
                <p>Gérez vos consultations, dossiers patients et collaborez avec votre équipe en toute simplicité</p>

                <div class="features">
                    <div class="feature-item">
                        <div class="feature-icon">📋</div>
                        <div>
                            <strong>Gestion complète</strong><br>
                            <small>Dossiers patients sécurisés</small>
                        </div>
                    </div>
                    <div class="feature-item">
                        <div class="feature-icon">🔒</div>
                        <div>
                            <strong>Sécurité maximale</strong><br>
                            <small>Données protégées et cryptées</small>
                        </div>
                    </div>
                    <div class="feature-item">
                        <div class="feature-icon">👥</div>
                        <div>
                            <strong>Collaboration</strong><br>
                            <small>Travail d'équipe facilité</small>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="signup-form-section">
            <div class="form-header">
                <h1>Créer un compte</h1>
                <p>Remplissez le formulaire pour commencer</p>
            </div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert">
                    <span>⚠️</span>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <form action="<%= request.getContextPath() %>/signup" method="post">
                <div class="form-row">
                    <div class="form-group">
                        <label for="nom">Nom <span class="required">*</span></label>
                        <div class="input-wrapper">
                            <input type="text" id="nom" name="nom" placeholder="Votre nom" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="prenom">Prénom <span class="required">*</span></label>
                        <div class="input-wrapper">
                            <input type="text" id="prenom" name="prenom" placeholder="Votre prénom" required>
                        </div>
                    </div>
                </div>

                <div class="form-group">
                    <label for="email">Adresse email <span class="required">*</span></label>
                    <div class="input-wrapper">
                        <input type="email" id="email" name="email" placeholder="exemple@email.com" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="password">Mot de passe <span class="required">*</span></label>
                    <div class="input-wrapper">
                        <input type="password" id="password" name="password" placeholder="Minimum 6 caractères" required minlength="6">
                    </div>
                </div>

                <div class="form-group">
                    <label for="role">Type de compte <span class="required">*</span></label>
                    <div class="input-wrapper">
                        <select id="role" name="role" required onchange="toggleSpecialite()">
                            <option value="">Sélectionnez un rôle</option>
                            <option value="MEDECIN_GENERALISTE">Médecin Généraliste</option>
                            <option value="MEDECIN_SPECIALISTE">Médecin Spécialiste</option>
                            <option value="INFIRMIER">Infirmier(ère)</option>
                        </select>
                    </div>
                </div>

                <div class="form-group specialite-group" id="specialiteGroup">
                    <label for="specialite">Spécialité <span class="required">*</span></label>
                    <div class="input-wrapper">
                        <select id="specialite" name="specialite">
                            <option value="">Sélectionnez une spécialité</option>
                            <option value="CARDIOLOGIE">Cardiologie</option>
                            <option value="DERMATOLOGIE">Dermatologie</option>
                            <option value="PEDIATRIE">Pédiatrie</option>
                            <option value="NEUROLOGIE">Neurologie</option>
                            <option value="ORTHOPÉDIE">Orthopédie</option>
                            <option value="PSYCHIATRIE">Psychiatrie</option>
                        </select>
                    </div>
                </div>

                <button type="submit" class="btn-signup">Créer mon compte</button>

                <div class="login-link">
                    Vous avez déjà un compte ?
                    <a href="<%= request.getContextPath() %>/login.jsp">Se connecter</a>
                </div>
            </form>
        </div>
    </div>

    <script>
        function toggleSpecialite() {
            const role = document.getElementById('role').value;
            const specialiteGroup = document.getElementById('specialiteGroup');
            const specialiteSelect = document.getElementById('specialite');

            if (role === 'MEDECIN_SPECIALISTE') {
                specialiteGroup.classList.add('show');
                specialiteSelect.required = true;
            } else {
                specialiteGroup.classList.remove('show');
                specialiteSelect.required = false;
                specialiteSelect.value = '';
            }
        }
    </script>
</body>
</html>