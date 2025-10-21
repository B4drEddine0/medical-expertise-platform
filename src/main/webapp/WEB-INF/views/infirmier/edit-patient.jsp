<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier Patient</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f0f2f5; }
        .navbar { background: linear-gradient(135deg, #1e40af 0%, #3b82f6 50%, #8b5cf6 100%); color: white; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; }
        .navbar h1 { font-size: 24px; }
        .navbar a { color: white; text-decoration: none; padding: 8px 16px; border-radius: 6px; transition: background 0.3s; }
        .navbar a:hover { background: rgba(255,255,255,0.2); }
        .container { max-width: 1000px; margin: 2rem auto; padding: 0 2rem; }
        .card { background: white; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); padding: 2rem; margin-bottom: 1.5rem; }
        .section-title { font-size: 18px; color: #1e293b; margin-bottom: 1rem; padding-left: 12px; border-left: 4px solid #3b82f6; }
        .grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; }
        .form-group { margin-bottom: 1rem; }
        .form-group label { display: block; margin-bottom: 0.5rem; color: #334155; font-weight: 600; font-size: 14px; }
        .form-group input, .form-group textarea { width: 100%; padding: 12px; border: 2px solid #e2e8f0; border-radius: 8px; font-size: 14px; transition: border 0.3s; }
        .form-group input:focus, .form-group textarea:focus { outline: none; border-color: #3b82f6; }
        .form-group textarea { resize: vertical; min-height: 80px; }
        .muted { color: #64748b; font-size: 14px; }
        .form-actions { display: flex; gap: 1rem; margin-top: 1rem; }
        .btn { padding: 10px 18px; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.3s; }
        .btn-primary { background: #3b82f6; color: white; }
        .btn-primary:hover { background: #2563eb; transform: translateY(-2px); }
        .btn-secondary { background: #64748b; color: white; }
        .btn-secondary:hover { background: #475569; }
        .alert-error { background: #fee2e2; color: #991b1b; padding: 1rem; border-radius: 8px; margin-bottom: 1rem; border-left: 4px solid #ef4444; }
        .pill { display: inline-block; padding: 4px 10px; background: #e2e8f0; border-radius: 999px; font-size: 12px; color: #334155; }
        .header-row { display: flex; justify-content: space-between; align-items: center; margin-bottom: .5rem; }
    </style>
</head>
<body>
<nav class="navbar">
    <h1>✏️ Modifier Patient</h1>
    <div>
        <a href="${pageContext.request.contextPath}/infirmier">Retour au Dashboard</a>
    </div>
</nav>

<div class="container">
    <c:if test="${error != null}">
        <div class="alert-error">⚠ ${error}</div>
    </c:if>

    <div class="card">
        <div class="header-row">
            <h2 class="section-title">Informations du patient</h2>
            <span class="pill">ID: ${patient.id}</span>
        </div>
        <p class="muted">${patient.nom} ${patient.prenom} • Né(e) le ${patient.dateNaissance} • NSS: ${patient.numeroSecuriteSociale}</p>
    </div>

    <div class="card">
        <h3 class="section-title">Coordonnées et infos médicales</h3>
        <form method="post" action="${pageContext.request.contextPath}/infirmier/update">
            <input type="hidden" name="patientId" value="${patient.id}">
            <div class="grid-2">
                <div class="form-group">
                    <label for="telephone">Téléphone</label>
                    <input type="tel" id="telephone" name="telephone" value="${patient.telephone}">
                </div>
                <div class="form-group">
                    <label for="mutuelle">Mutuelle</label>
                    <input type="text" id="mutuelle" name="mutuelle" value="${patient.mutuelle}">
                </div>
            </div>
            <div class="form-group">
                <label for="adresse">Adresse</label>
                <input type="text" id="adresse" name="adresse" value="${patient.adresse}">
            </div>
            <div class="form-group">
                <label for="antecedents">Antécédents Médicaux</label>
                <textarea id="antecedents" name="antecedents">${patient.antecedents}</textarea>
            </div>
            <div class="form-group">
                <label for="allergies">Allergies</label>
                <textarea id="allergies" name="allergies">${patient.allergies}</textarea>
            </div>
            <div class="form-group">
                <label for="traitementsEnCours">Traitements en Cours</label>
                <textarea id="traitementsEnCours" name="traitementsEnCours">${patient.traitementsEnCours}</textarea>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-primary">Enregistrer les modifications</button>
                <a href="${pageContext.request.contextPath}/infirmier/patients" class="btn btn-secondary">Annuler</a>
            </div>
        </form>
    </div>

    <div class="card">
        <h3 class="section-title">Signes vitaux</h3>
        <form method="post" action="${pageContext.request.contextPath}/infirmier/update-vitals">
            <input type="hidden" name="patientId" value="${patient.id}">
            <div class="grid-2">
                <div class="form-group">
                    <label for="tensionArterielle">Tension Artérielle (mmHg)</label>
                    <input type="text" id="tensionArterielle" name="tensionArterielle" value="${patient.signesVitaux.tensionArterielle}">
                </div>
                <div class="form-group">
                    <label for="frequenceCardiaque">Fréquence Cardiaque (bpm)</label>
                    <input type="number" id="frequenceCardiaque" name="frequenceCardiaque" value="${patient.signesVitaux.frequenceCardiaque}">
                </div>
            </div>
            <div class="grid-2">
                <div class="form-group">
                    <label for="temperatureCorporelle">Température (°C)</label>
                    <input type="number" step="0.1" id="temperatureCorporelle" name="temperatureCorporelle" value="${patient.signesVitaux.temperatureCorporelle}">
                </div>
                <div class="form-group">
                    <label for="frequenceRespiratoire">Fréquence Respiratoire (/min)</label>
                    <input type="number" id="frequenceRespiratoire" name="frequenceRespiratoire" value="${patient.signesVitaux.frequenceRespiratoire}">
                </div>
            </div>
            <div class="grid-2">
                <div class="form-group">
                    <label for="poids">Poids (kg)</label>
                    <input type="number" step="0.1" id="poids" name="poids" value="${patient.signesVitaux.poids}">
                </div>
                <div class="form-group">
                    <label for="taille">Taille (cm)</label>
                    <input type="number" step="0.1" id="taille" name="taille" value="${patient.signesVitaux.taille}">
                </div>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-primary">Mettre à jour les signes vitaux</button>
            </div>
        </form>
    </div>
</div>
</body>
</html>