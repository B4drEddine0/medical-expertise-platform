<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de bord - Médecin Spécialiste</title>
    <style>
        * { margin:0; padding:0; box-sizing: border-box; }
        body { fon't-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background:#f8fafc; color:#0f172a; }
        .navbar { background: linear-gradient(135deg, #22c55e, #06b6d4); color:white; padding:16px 24px; display:flex; justify-content:space-between; align-items:center; }
        .navbar a { color:white; text-decoration:none; padding:8px 14px; border-radius:8px; }
        .navbar a:hover { background: rgba(255,255,255,0.18); }
        .container { max-width: 1100px; margin: 24px auto; padding: 0 20px; }
        .card { background:white; border-radius:14px; box-shadow: 0 4px 16px rgba(2,6,23,0.08); padding:18px; }
        h2 { font-size:20px; margin-bottom:12px; }
        table { width:100%; border-collapse: collapse; }
        th, td { padding: 10px 8px; border-bottom:1px solid #e2e8f0; text-align:left; }
        th { font-size: 13px; color:#475569; text-transform: uppercase; letter-spacing:.04em; }
        .row-actions { display:flex; gap:8px; }
        textarea, select { width:100%; padding:10px; border:2px solid #e2e8f0; border-radius:8px; }
        .btn { padding:8px 12px; border:none; border-radius:8px; cursor:pointer; font-weight:600; }
        .btn-primary { background:#3b82f6; color:white; }
        .btn-primary:hover { background:#2563eb; }
        .pill { display:inline-block; padding:3px 8px; background:#e2e8f0; border-radius:999px; font-size:12px; color:#334155; }
        .muted { color:#64748b; font-size:14px; }
        .alert { padding:10px 12px; border-radius:8px; margin-bottom:12px; }
        .alert-success { background:#ecfdf5; color:#065f46; border:1px solid #10b981; }
        .alert-error { background:#fef2f2; color:#991b1b; border:1px solid #ef4444; }
        .section { margin-bottom: 20px; }
    </style>
</head>
<body>
<nav class="navbar">
    <div>🧠 Tableau de bord - Spécialiste</div>
    <div>
        <a href="${pageContext.request.contextPath}/logout">Se déconnecter</a>
    </div>
</nav>
<div class="container">
    <c:if test="${param.success != null}"><div class="alert alert-success">✅ ${param.success}</div></c:if>
    <c:if test="${param.error != null}"><div class="alert alert-error">⚠ ${param.error}</div></c:if>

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
            <c:forEach items="${myConsultations}" var="cst">
                <tr>
                    <td>${cst.patient.nom} ${cst.patient.prenom}</td>
                    <td>${cst.dateConsultation}</td>
                    <td><span class="pill">${cst.statut}</span></td>
                    <td class="row-actions">
                        <form method="post" action="${pageContext.request.contextPath}/specialiste/change-status">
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
                <tr>
                    <td colspan="4">
                        <form method="post" action="${pageContext.request.contextPath}/specialiste/update-notes">
                            <input type="hidden" name="consultationId" value="${cst.id}">
                            <div class="section">
                                <label>Examen clinique</label>
                                <textarea name="examenClinique">${cst.examenClinique}</textarea>
                            </div>
                            <div class="section">
                                <label>Symptômes</label>
                                <textarea name="symptomes">${cst.symptomes}</textarea>
                            </div>
                            <div class="section">
                                <label>Diagnostic</label>
                                <textarea name="diagnostic">${cst.diagnostic}</textarea>
                            </div>
                            <div class="section">
                                <label>Traitement</label>
                                <textarea name="traitement">${cst.traitement}</textarea>
                            </div>
                            <button class="btn btn-primary" type="submit">Enregistrer les notes</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty myConsultations}">
                <tr><td colspan="4" class="muted">Aucune consultation assignée pour le moment.</td></tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
