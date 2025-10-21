<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nouveau Patient</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f0f2f5; }
        .navbar { background: linear-gradient(135deg, #1e40af 0%, #3b82f6 50%, #8b5cf6 100%); color: white; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; }
        .navbar h1 { font-size: 24px; }
        .navbar a { color: white; text-decoration: none; padding: 8px 16px; border-radius: 6px; transition: background 0.3s; }
        .navbar a:hover { background: rgba(255,255,255,0.2); }
        .container { max-width: 900px; margin: 2rem auto; padding: 0 2rem; }
        .form-container { background: white; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); padding: 2rem; }
        .form-header { margin-bottom: 2rem; padding-bottom: 1rem; border-bottom: 2px solid #e2e8f0; }
        .form-header h2 { font-size: 24px; color: #1e293b; }
        .form-section { margin-bottom: 2rem; }
        .form-section h3 { font-size: 16px; color: #475569; margin-bottom: 1rem; padding-left: 12px; border-left: 4px solid #3b82f6; }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; margin-bottom: 1rem; }
        .form-group { margin-bottom: 1rem; }
        .form-group label { display: block; margin-bottom: 0.5rem; color: #334155; font-weight: 600; font-size: 14px; }
        .form-group input, .form-group textarea { width: 100%; padding: 12px; border: 2px solid #e2e8f0; border-radius: 8px; font-size: 14px; transition: border 0.3s; }
        .form-group input:focus, .form-group textarea:focus { outline: none; border-color: #3b82f6; }
        .form-group textarea { resize: vertical; min-height: 80px; }
        .checkbox-group { display: flex; align-items: center; gap: 10px; margin-top: 1.5rem; padding: 1rem; background: #f8fafc; border-radius: 8px; }
        .checkbox-group input[type="checkbox"] { width: 20px; height: 20px; }
        .checkbox-group label { margin: 0; font-weight: 500; }
        .form-actions { display: flex; gap: 1rem; margin-top: 2rem; padding-top: 2rem; border-top: 2px solid #e2e8f0; }
        .btn { padding: 12px 24px; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.3s; }
        .btn-primary { background: #3b82f6; color: white; }
        .btn-primary:hover { background: #2563eb; transform: translateY(-2px); }
        .btn-secondary { background: #64748b; color: white; }
        .btn-secondary:hover { background: #475569; }
        .alert-error { background: #fee2e2; color: #991b1b; padding: 1rem; border-radius: 8px; margin-bottom: 1rem; border-left: 4px solid #ef4444; }
        .required { color: #ef4444; }
    </style>
</head>
<body>
    <nav class="navbar">
        <h1>🏥 Nouveau Patient</h1>
        <div>
            <a href="${pageContext.request.contextPath}/infirmier">Retour au Dashboard</a>
        </div>
    </nav>

    <div class="container">
        <div class="form-container">
            <div class="form-header">
                <h2>Enregistrement d'un nouveau patient</h2>
            </div>

            <c:if test="${error != null}">
                <div class="alert-error">⚠ ${error}</div>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/infirmier/add">
                <div class="form-section">
                    <h3>Informations Personnelles</h3>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="nom">Nom <span class="required">*</span></label>
                            <input type="text" id="nom" name="nom" required>
                        </div>
                        <div class="form-group">
                            <label for="prenom">Prénom <span class="required">*</span></label>
                            <input type="text" id="prenom" name="prenom" required>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="dateNaissance">Date de Naissance <span class="required">*</span></label>
                            <input type="date" id="dateNaissance" name="dateNaissance" required>
                        </div>
                        <div class="form-group">
                            <label for="numeroSecuriteSociale">Numéro de Sécurité Sociale <span class="required">*</span></label>
                            <input type="text" id="numeroSecuriteSociale" name="numeroSecuriteSociale" required>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="telephone">Téléphone</label>
                            <input type="tel" id="telephone" name="telephone">
                        </div>
                        <div class="form-group">
                            <label for="mutuelle">Mutuelle</label>
                            <input type="text" id="mutuelle" name="mutuelle">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="adresse">Adresse</label>
                        <input type="text" id="adresse" name="adresse">
                    </div>
                </div>

                <div class="form-section">
                    <h3>Informations Médicales</h3>
                    <div class="form-group">
                        <label for="antecedents">Antécédents Médicaux</label>
                        <textarea id="antecedents" name="antecedents" placeholder="Maladies antérieures, chirurgies..."></textarea>
                    </div>
                    <div class="form-group">
                        <label for="allergies">Allergies</label>
                        <textarea id="allergies" name="allergies" placeholder="Médicaments, aliments..."></textarea>
                    </div>
                    <div class="form-group">
                        <label for="traitementsEnCours">Traitements en Cours</label>
                        <textarea id="traitementsEnCours" name="traitementsEnCours" placeholder="Médicaments actuels..."></textarea>
                    </div>
                </div>

                <div class="form-section">
                    <h3>Signes Vitaux</h3>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="tensionArterielle">Tension Artérielle (mmHg)</label>
                            <input type="text" id="tensionArterielle" name="tensionArterielle" placeholder="Ex: 120/80">
                        </div>
                        <div class="form-group">
                            <label for="frequenceCardiaque">Fréquence Cardiaque (bpm)</label>
                            <input type="number" id="frequenceCardiaque" name="frequenceCardiaque" placeholder="Ex: 72">
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="temperatureCorporelle">Température (°C)</label>
                            <input type="number" step="0.1" id="temperatureCorporelle" name="temperatureCorporelle" placeholder="Ex: 37.0">
                        </div>
                        <div class="form-group">
                            <label for="frequenceRespiratoire">Fréquence Respiratoire (/min)</label>
                            <input type="number" id="frequenceRespiratoire" name="frequenceRespiratoire" placeholder="Ex: 16">
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="poids">Poids (kg)</label>
                            <input type="number" step="0.1" id="poids" name="poids" placeholder="Ex: 70.5">
                        </div>
                        <div class="form-group">
                            <label for="taille">Taille (cm)</label>
                            <input type="number" step="0.1" id="taille" name="taille" placeholder="Ex: 175">
                        </div>
                    </div>
                </div>

                <div class="checkbox-group">
                    <input type="checkbox" id="addToQueue" name="addToQueue" value="true">
                    <label for="addToQueue">Ajouter directement à la file d'attente</label>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">Enregistrer le Patient</button>
                    <a href="${pageContext.request.contextPath}/infirmier" class="btn btn-secondary">Annuler</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
