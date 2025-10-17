<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Inscription - Plateforme Médicale</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 20px; }
        .signup-container { background: white; padding: 40px; border-radius: 10px; box-shadow: 0 10px 25px rgba(0,0,0,0.2); width: 100%; max-width: 500px; }
        h2 { text-align: center; color: #333; margin-bottom: 30px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 5px; color: #555; font-weight: 500; }
        input[type="text"], input[type="email"], input[type="password"], select { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; }
        input:focus, select:focus { outline: none; border-color: #667eea; }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
        .btn-signup { width: 100%; padding: 12px; background: #667eea; color: white; border: none; border-radius: 5px; font-size: 16px; font-weight: 600; cursor: pointer; transition: background 0.3s; }
        .btn-signup:hover { background: #5568d3; }
        .error-message { background: #fee; color: #c33; padding: 10px; border-radius: 5px; margin-bottom: 20px; border-left: 4px solid #c33; }
        .login-link { text-align: center; margin-top: 20px; color: #666; }
        .login-link a { color: #667eea; text-decoration: none; font-weight: 600; }
        .login-link a:hover { text-decoration: underline; }
        .conditional-field { display: none; }
    </style>
</head>
<body>
    <div class="signup-container">
        <h2>🏥 Inscription</h2>

        <% if (request.getAttribute("error") != null) { %>
            <div class="error-message">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <form action="signup" method="post" onsubmit="return validateForm()">
            <div class="form-row">
                <div class="form-group">
                    <label for="nom">Nom *</label>
                    <input type="text" id="nom" name="nom" required>
                </div>

                <div class="form-group">
                    <label for="prenom">Prénom *</label>
                    <input type="text" id="prenom" name="prenom" required>
                </div>
            </div>

            <div class="form-group">
                <label for="email">Email *</label>
                <input type="email" id="email" name="email" required>
            </div>

            <div class="form-group">
                <label for="role">Rôle *</label>
                <select id="role" name="role" required onchange="toggleConditionalFields()">
                    <option value="">Sélectionnez un rôle</option>
                    <option value="MEDECIN_GENERALISTE">Médecin Généraliste</option>
                    <option value="MEDECIN_SPECIALISTE">Médecin Spécialiste</option>
                    <option value="INFIRMIER">Infirmier</option>
                </select>
            </div>

            <div class="form-group conditional-field" id="specialiteField">
                <label for="specialite">Spécialité *</label>
                <select id="specialite" name="specialite">
                    <option value="">Sélectionnez une spécialité</option>
                    <option value="CARDIOLOGIE">Cardiologie</option>
                    <option value="DERMATOLOGIE">Dermatologie</option>
                    <option value="PEDIATRIE">Pédiatrie</option>
                    <option value="NEUROLOGIE">Neurologie</option>
                    <option value="ORTHOPÉDIE">Orthopédie</option>
                    <option value="PSYCHIATRIE">Psychiatrie</option>
                    <option value="RADIOLOGIE">Radiologie</option>
                    <option value="OPHTALMOLOGIE">Ophtalmologie</option>
                </select>
            </div>



            <div class="form-row">
                <div class="form-group">
                    <label for="password">Mot de passe *</label>
                    <input type="password" id="password" name="password" required minlength="6">
                </div>

                <div class="form-group">
                    <label for="confirmPassword">Confirmer *</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" required minlength="6">
                </div>
            </div>

            <button type="submit" class="btn-signup">S'inscrire</button>

            <div class="login-link">
                Vous avez déjà un compte? <a href="login">Se connecter</a>
            </div>
        </form>
    </div>

    <script>
        function toggleConditionalFields() {
            const role = document.getElementById('role').value;
            const specialiteField = document.getElementById('specialiteField');
            const specialiteInput = document.getElementById('specialite');

            if (role === 'MEDECIN_SPECIALISTE') {
                specialiteField.style.display = 'block';
                specialiteInput.required = true;
            } else if (role === 'MEDECIN_GENERALISTE' || role === 'INFIRMIER') {
                specialiteField.style.display = 'none';
                specialiteInput.required = false;
            } else {
                specialiteField.style.display = 'none';
                specialiteInput.required = false;
            }
        }

        function validateForm() {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;

            if (password !== confirmPassword) {
                alert('Les mots de passe ne correspondent pas');
                return false;
            }

            if (password.length < 6) {
                alert('Le mot de passe doit contenir au moins 6 caractères');
                return false;
            }

            return true;
        }
    </script>
</body>
</html>