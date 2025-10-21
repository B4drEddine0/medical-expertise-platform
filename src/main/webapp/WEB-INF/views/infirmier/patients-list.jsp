<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Patients</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f0f2f5; }
        .navbar { background: linear-gradient(135deg, #1e40af 0%, #3b82f6 50%, #8b5cf6 100%); color: white; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; }
        .navbar h1 { font-size: 24px; }
        .navbar a { color: white; text-decoration: none; padding: 8px 16px; border-radius: 6px; transition: background 0.3s; }
        .navbar a:hover { background: rgba(255,255,255,0.2); }
        .container { max-width: 1400px; margin: 2rem auto; padding: 0 2rem; }
        .search-bar { background: white; padding: 1.5rem; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); margin-bottom: 1.5rem; display: flex; gap: 1rem; }
        .search-bar input { flex: 1; padding: 12px; border: 2px solid #e2e8f0; border-radius: 8px; font-size: 14px; }
        .search-bar input:focus { outline: none; border-color: #3b82f6; }
        .btn { padding: 12px 24px; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; text-decoration: none; display: inline-block; transition: all 0.3s; }
        .btn-primary { background: #3b82f6; color: white; }
        .btn-primary:hover { background: #2563eb; }
        .btn-sm { padding: 6px 12px; font-size: 12px; }
        .btn-success { background: #10b981; color: white; }
        .btn-warning { background: #f59e0b; color: white; }
        .btn-danger { background: #ef4444; color: white; }
        .table-container { background: white; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); overflow: hidden; }
        .table-header { background: #f8fafc; padding: 1rem 1.5rem; border-bottom: 1px solid #e2e8f0; display: flex; justify-content: space-between; align-items: center; }
        .table-header h2 { font-size: 18px; color: #1e293b; }
        table { width: 100%; border-collapse: collapse; }
        th { background: #f8fafc; padding: 1rem; text-align: left; font-weight: 600; color: #475569; font-size: 14px; }
        td { padding: 1rem; border-top: 1px solid #e2e8f0; color: #334155; }
        tr:hover { background: #f8fafc; }
        .badge { padding: 4px 12px; border-radius: 12px; font-size: 12px; font-weight: 600; }
        .badge-success { background: #d1fae5; color: #065f46; }
        .badge-warning { background: #fef3c7; color: #92400e; }
        .actions { display: flex; gap: 0.5rem; }
        .empty-state { text-align: center; padding: 3rem; color: #64748b; }
    </style>
</head>
<body>
    <nav class="navbar">
        <h1>🏥 Liste des Patients</h1>
        <div>
            <a href="${pageContext.request.contextPath}/infirmier">Dashboard</a>
            <a href="${pageContext.request.contextPath}/infirmier/add">+ Nouveau</a>
            <a href="${pageContext.request.contextPath}/logout">Déconnexion</a>
        </div>
    </nav>

    <div class="container">
        <div class="search-bar">
            <form method="get" action="${pageContext.request.contextPath}/infirmier/search" style="display: flex; gap: 1rem; width: 100%;">
                <input type="text" name="q" placeholder="Rechercher par nom, prénom ou numéro de sécurité sociale..." value="${searchTerm}">
                <button type="submit" class="btn btn-primary">🔍 Rechercher</button>
            </form>
        </div>

        <div class="table-container">
            <div class="table-header">
                <h2>Tous les patients (${patients.size()})</h2>
                <a href="${pageContext.request.contextPath}/infirmier/add" class="btn btn-primary">+ Nouveau Patient</a>
            </div>
            <c:choose>
                <c:when test="${not empty patients}">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Nom & Prénom</th>
                                <th>Date de Naissance</th>
                                <th>Numéro SS</th>
                                <th>Téléphone</th>
                                <th>Statut</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="patient" items="${patients}">
                                <tr>
                                    <td>#${patient.id}</td>
                                    <td><strong>${patient.nom} ${patient.prenom}</strong></td>
                                    <td>${patient.dateNaissance}</td>
                                    <td>${patient.numeroSecuriteSociale}</td>
                                    <td>${patient.telephone != null ? patient.telephone : '-'}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${patient.enFileAttente}">
                                                <span class="badge badge-warning">En attente</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-success">Actif</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <div class="actions">
                                            <a href="${pageContext.request.contextPath}/infirmier/edit?id=${patient.id}" class="btn btn-sm btn-warning">✏️ Modifier</a>
                                            <c:if test="${!patient.enFileAttente}">
                                                <form method="post" action="${pageContext.request.contextPath}/infirmier/add-to-queue" style="display:inline;">
                                                    <input type="hidden" name="patientId" value="${patient.id}">
                                                    <button type="submit" class="btn btn-sm btn-success">+ File</button>
                                                </form>
                                            </c:if>
                                            <form method="post" action="${pageContext.request.contextPath}/infirmier/delete"
                                                  onsubmit="return confirm('Êtes-vous sûr de vouloir supprimer ce patient ?');" style="display:inline;">
                                                <input type="hidden" name="patientId" value="${patient.id}">
                                                <button type="submit" class="btn btn-sm btn-danger">🗑️</button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <p>Aucun patient trouvé</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>
