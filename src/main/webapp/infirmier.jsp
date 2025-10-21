<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Infirmier</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f0f2f5; }
        .navbar { background: linear-gradient(135deg, #1e40af 0%, #3b82f6 50%, #8b5cf6 100%); color: white; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .navbar h1 { font-size: 24px; }
        .navbar a { color: white; text-decoration: none; padding: 8px 16px; border-radius: 6px; transition: background 0.3s; }
        .navbar a:hover { background: rgba(255,255,255,0.2); }
        .container { max-width: 1400px; margin: 2rem auto; padding: 0 2rem; }
        .alert { padding: 1rem; border-radius: 8px; margin-bottom: 1rem; }
        .alert-success { background: #d1fae5; color: #065f46; border-left: 4px solid #10b981; }
        .alert-error { background: #fee2e2; color: #991b1b; border-left: 4px solid #ef4444; }
        .stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1.5rem; margin-bottom: 2rem; }
        .stat-card { background: white; padding: 1.5rem; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); border-left: 4px solid #3b82f6; }
        .stat-card h3 { color: #64748b; font-size: 14px; font-weight: 600; margin-bottom: 0.5rem; }
        .stat-card .number { font-size: 32px; font-weight: 700; color: #1e293b; }
        .actions { display: flex; gap: 1rem; margin-bottom: 2rem; flex-wrap: wrap; }
        .btn { padding: 12px 24px; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; text-decoration: none; display: inline-block; transition: all 0.3s; }
        .btn-primary { background: #3b82f6; color: white; }
        .btn-primary:hover { background: #2563eb; transform: translateY(-2px); box-shadow: 0 4px 12px rgba(59,130,246,0.3); }
        .btn-success { background: #10b981; color: white; }
        .btn-success:hover { background: #059669; }
        .table-container { background: white; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); overflow: hidden; }
        .table-header { background: #f8fafc; padding: 1rem 1.5rem; border-bottom: 1px solid #e2e8f0; }
        .table-header h2 { font-size: 18px; color: #1e293b; }
        table { width: 100%; border-collapse: collapse; }
        th { background: #f8fafc; padding: 1rem; text-align: left; font-weight: 600; color: #475569; font-size: 14px; }
        td { padding: 1rem; border-top: 1px solid #e2e8f0; color: #334155; }
        tr:hover { background: #f8fafc; }
        .badge { padding: 4px 12px; border-radius: 12px; font-size: 12px; font-weight: 600; }
        .badge-success { background: #d1fae5; color: #065f46; }
        .badge-warning { background: #fef3c7; color: #92400e; }
        .btn-sm { padding: 6px 12px; font-size: 12px; }
        .btn-danger { background: #ef4444; color: white; }
        .btn-danger:hover { background: #dc2626; }
        .empty-state { text-align: center; padding: 3rem; color: #64748b; }
    </style>
</head>
<body>
    <nav class="navbar">
        <h1>🏥 Dashboard Infirmier</h1>
        <div>
            <a href="${pageContext.request.contextPath}/infirmier">Accueil</a>
            <a href="${pageContext.request.contextPath}/infirmier/patients">Patients</a>
            <a href="${pageContext.request.contextPath}/infirmier/queue">File d'attente</a>
            <a href="${pageContext.request.contextPath}/logout">Déconnexion</a>
        </div>
    </nav>

    <div class="container">
        <c:if test="${param.success != null}">
            <div class="alert alert-success">✓ ${param.success}</div>
        </c:if>
        <c:if test="${param.error != null}">
            <div class="alert alert-error">⚠ ${param.error}</div>
        </c:if>

        <div class="stats-grid">
            <div class="stat-card">
                <h3>PATIENTS AUJOURD'HUI</h3>
                <div class="number">${todayCount}</div>
            </div>
            <div class="stat-card">
                <h3>FILE D'ATTENTE</h3>
                <div class="number">${queueCount}</div>
            </div>
        </div>

        <div class="actions">
            <a href="${pageContext.request.contextPath}/infirmier/add" class="btn btn-primary">+ Nouveau Patient</a>
            <a href="${pageContext.request.contextPath}/infirmier/queue" class="btn btn-success">Voir File d'Attente</a>
        </div>

        <div class="table-container">
            <div class="table-header">
                <h2>Patients du jour</h2>
            </div>
            <c:choose>
                <c:when test="${not empty todayPatients}">
                    <table>
                        <thead>
                            <tr>
                                <th>Nom & Prénom</th>
                                <th>Numéro SS</th>
                                <th>Heure d'arrivée</th>
                                <th>Signes Vitaux</th>
                                <th>Statut</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="patient" items="${todayPatients}">
                                <tr>
                                    <td><strong>${patient.nom} ${patient.prenom}</strong></td>
                                    <td>${patient.numeroSecuriteSociale}</td>
                                    <td>${patient.heureArrivee}</td>
                                    <td>
                                        <c:if test="${patient.signesVitaux != null}">
                                            TA: ${patient.signesVitaux.tensionArterielle},
                                            T°: ${patient.signesVitaux.temperatureCorporelle}°C
                                        </c:if>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${patient.enFileAttente}">
                                                <span class="badge badge-warning">En attente</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-success">Enregistré</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${!patient.enFileAttente}">
                                                <form method="post" action="${pageContext.request.contextPath}/infirmier/add-to-queue" style="display:inline;">
                                                    <input type="hidden" name="patientId" value="${patient.id}">
                                                    <button type="submit" class="btn btn-sm btn-success">Ajouter à la file</button>
                                                </form>
                                            </c:when>
                                            <c:otherwise>
                                                <form method="post" action="${pageContext.request.contextPath}/infirmier/remove-from-queue" style="display:inline;">
                                                    <input type="hidden" name="patientId" value="${patient.id}">
                                                    <button type="submit" class="btn btn-sm btn-danger">Retirer</button>
                                                </form>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <p>Aucun patient enregistré aujourd'hui</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>
