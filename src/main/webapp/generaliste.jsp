<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de bord - Médecin Généraliste</title>
    <style>
        * { margin:0; padding:0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background:#f8fafc; color:#0f172a; }
        .navbar { background: linear-gradient(135deg, #0ea5e9, #6366f1); color:white; padding:16px 24px; display:flex; justify-content:space-between; align-items:center; }
        .navbar a { color:white; text-decoration:none; padding:8px 14px; border-radius:8px; }
        .navbar a:hover { background: rgba(255,255,255,0.18); }
        .container { max-width: 1200px; margin: 24px auto; padding: 0 20px; }
        .grid { display:grid; grid-template-columns: 1fr 1fr; gap: 20px; }
        .card { background:white; border-radius:14px; box-shadow: 0 4px 16px rgba(2,6,23,0.08); padding:18px; }
        h2 { font-size:20px; margin-bottom:12px; }
        table { width:100%; border-collapse: collapse; }
        th, td { padding: 10px 8px; border-bottom:1px solid #e2e8f0; text-align:left; }
        th { font-size: 13px; color:#475569; text-transform: uppercase; letter-spacing:.04em; }
        .row-actions { display:flex; gap:8px; }
        input[type="text"], textarea, select { width:100%; padding:10px; border:2px solid #e2e8f0; border-radius:8px; }
        .btn { padding:8px 12px; border:none; border-radius:8px; cursor:pointer; font-weight:600; }
        .btn-primary { background:#3b82f6; color:white; }
        .btn-primary:hover { background:#2563eb; }
        .pill { display:inline-block; padding:3px 8px; background:#e2e8f0; border-radius:999px; font-size:12px; color:#334155; }
        .muted { color:#64748b; font-size:14px; }
        .alert { padding:10px 12px; border-radius:8px; margin-bottom:12px; }
        .alert-success { background:#ecfdf5; color:#065f46; border:1px solid #10b981; }
        .alert-error { background:#fef2f2; color:#991b1b; border:1px solid #ef4444; }
        .section { margin-bottom: 20px; }
        .toggle-btn { cursor:pointer; background:#f1f5f9; border:none; padding:4px 8px; border-radius:6px; font-weight:bold; color:#475569; }
        .toggle-btn:hover { background:#e2e8f0; }
        .consultation-details { display:none; }
        .consultation-details.expanded { display:table-row; }
    </style>
</head>
<body>
<nav class="navbar">
    <div>🩺 Tableau de bord - Généraliste</div>
    <div>
        <a href="${pageContext.request.contextPath}/logout">Se déconnecter</a>
    </div>
</nav>
<div class="container">
    <c:if test="${param.success != null}"><div class="alert alert-success">✅ ${param.success}</div></c:if>
    <c:if test="${param.error != null}"><div class="alert alert-error">⚠ ${param.error}</div></c:if>

    <div class="grid">
        <div class="card">
            <h2>File d'attente des patients</h2>
            <p class="muted">Patients en attente d'une consultation. Créez une consultation pour les prendre en charge.</p>
            <table>
                <thead>
                <tr>
                    <th>Patient</th>
                    <th>NSS</th>
                    <th>Arrivé le</th>
                    <th>Action</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${queuePatients}" var="p">
                    <tr>
                        <td>${p.nom} ${p.prenom}</td>
                        <td><span class="pill">${p.numeroSecuriteSociale}</span></td>
                        <td>${p.heureArrivee}</td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/generaliste/create-consultation">
                                <input type="hidden" name="patientId" value="${p.id}">
                                <input type="text" name="motif" placeholder="Motif" required>
                                <input type="text" name="observations" placeholder="Observations">
                                <button type="submit" class="btn btn-primary">Créer consultation</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty queuePatients}">
                    <tr><td colspan="4" class="muted">Aucun patient en file d'attente.</td></tr>
                </c:if>
                </tbody>
            </table>
        </div>

        <div class="card">
            <h2>Mes consultations</h2>
            <table>
                <thead>
                <tr>
                    <th>Patient</th>
                    <th>Date</th>
                    <th>Statut</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${myConsultations}" var="cst" varStatus="status">
                    <tr>
                        <td>
                            <button class="toggle-btn" onclick="toggleConsultation(${status.index})" id="toggleBtn${status.index}">+</button>
                            ${cst.patient.nom} ${cst.patient.prenom}
                        </td>
                        <td>${cst.dateConsultation}</td>
                        <td><span class="pill">${cst.statut}</span></td>
                        <td class="row-actions">
                            <form method="post" action="${pageContext.request.contextPath}/generaliste/change-status">
                                <input type="hidden" name="consultationId" value="${cst.id}">
                                <select name="statut">
                                    <option value="EN_COURS" ${cst.statut == 'EN_COURS' ? 'selected' : ''}>En cours</option>
                                    <option value="TERMINEE" ${cst.statut == 'TERMINEE' ? 'selected' : ''}>Terminée</option>
                                    <option value="ANNULEE" ${cst.statut == 'ANNULEE' ? 'selected' : ''}>Annulée</option>
                                </select>
                                <button class="btn btn-primary" type="submit">Changer</button>
                            </form>
                        </td>
                    </tr>
                    <tr class="consultation-details" id="details${status.index}">
                        <td colspan="4">
                            <form method="post" action="${pageContext.request.contextPath}/generaliste/update-notes">
                                <input type="hidden" name="consultationId" value="${cst.id}">
                                <div class="grid">
                                    <div class="section">
                                        <label>Examen clinique</label>
                                        <textarea name="examenClinique">${cst.examenClinique}</textarea>
                                    </div>
                                    <div class="section">
                                        <label>Symptômes</label>
                                        <textarea name="symptomes">${cst.symptomes}</textarea>
                                    </div>
                                </div>
                                <div class="grid">
                                    <div class="section">
                                        <label>Diagnostic</label>
                                        <textarea name="diagnostic">${cst.diagnostic}</textarea>
                                    </div>
                                    <div class="section">
                                        <label>Traitement</label>
                                        <textarea name="traitement">${cst.traitement}</textarea>
                                    </div>
                                </div>
                                <button class="btn btn-primary" type="submit">Enregistrer les notes</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty myConsultations}">
                    <tr><td colspan="4" class="muted">Aucune consultation pour le moment.</td></tr>
                </c:if>
                </tbody>
            </table>
        </div>
        </div>

        <div class="card" style="margin-top:20px;">
            <h2>Tous les patients</h2>
            <p class="muted">Liste complète des patients enregistrés. Cliquez pour voir les détails.</p>
            <table>
                <thead>
                <tr>
                    <th>Patient</th>
                    <th>NSS</th>
                    <th>Téléphone</th>
                    <th>Dernière arrivée</th>
                    <th>Action</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${allPatients}" var="p">
                    <tr>
                        <td>${p.nom} ${p.prenom}</td>
                        <td><span class="pill">${p.numeroSecuriteSociale}</span></td>
                        <td>${p.telephone}</td>
                        <td>${p.heureArrivee}</td>
                        <td>
                            <a class="btn btn-primary" href="${pageContext.request.contextPath}/generaliste/patient?id=${p.id}">Voir détails</a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty allPatients}">
                    <tr><td colspan="5" class="muted">Aucun patient trouvé.</td></tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
<script>
    function toggleConsultation(index) {
        const details = document.getElementById('details' + index);
        const toggleBtn = document.getElementById('toggleBtn' + index);
        
        if (details.classList.contains('expanded')) {
            details.classList.remove('expanded');
            toggleBtn.textContent = '+';
        } else {
            details.classList.add('expanded');
            toggleBtn.textContent = '-';
        }
    }
</script>
</body>
</html>
