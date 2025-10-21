<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>File d'Attente</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f0f2f5; }
        .navbar { background: linear-gradient(135deg, #1e40af 0%, #3b82f6 50%, #8b5cf6 100%); color: white; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; }
        .navbar h1 { font-size: 24px; }
        .navbar a { color: white; text-decoration: none; padding: 8px 16px; border-radius: 6px; transition: background 0.3s; }
        .navbar a:hover { background: rgba(255,255,255,0.2); }
        .container { max-width: 1200px; margin: 2rem auto; padding: 0 2rem; }
        .queue-header { background: white; padding: 2rem; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); margin-bottom: 2rem; text-align: center; }
        .queue-header h2 { font-size: 28px; color: #1e293b; margin-bottom: 0.5rem; }
        .queue-count { font-size: 48px; font-weight: 700; color: #3b82f6; }
        .queue-list { display: grid; gap: 1rem; }
        .queue-item { background: white; padding: 1.5rem; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); display: flex; justify-content: space-between; align-items: center; border-left: 4px solid #3b82f6; transition: transform 0.2s; }
        .queue-item:hover { transform: translateY(-2px); box-shadow: 0 4px 12px rgba(0,0,0,0.15); }
        .patient-info h3 { font-size: 18px; color: #1e293b; margin-bottom: 0.5rem; }
        .patient-details { color: #64748b; font-size: 14px; }
        .patient-details span { margin-right: 1.5rem; }
        .vital-signs { background: #f8fafc; padding: 1rem; border-radius: 8px; margin-top: 0.5rem; }
        .vital-signs span { display: inline-block; margin-right: 1rem; font-size: 13px; color: #475569; }
        .queue-actions { display: flex; gap: 0.5rem; }
        .btn { padding: 10px 20px; border: none; border-radius: 8px; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.3s; }
        .btn-danger { background: #ef4444; color: white; }
        .btn-danger:hover { background: #dc2626; }
        .empty-state { text-align: center; padding: 4rem; background: white; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        .empty-state-icon { font-size: 64px; margin-bottom: 1rem; }
        .empty-state p { color: #64748b; font-size: 18px; }
        .position-badge { background: #3b82f6; color: white; width: 40px; height: 40px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 18px; margin-right: 1rem; }
    </style>
</head>
<body>
    <nav class="navbar">
        <h1>🏥 File d'Attente</h1>
        <div>
            <a href="${pageContext.request.contextPath}/infirmier">Dashboard</a>
            <a href="${pageContext.request.contextPath}/infirmier/patients">Patients</a>
            <a href="${pageContext.request.contextPath}/logout">Déconnexion</a>
        </div>
    </nav>

    <div class="container">
        <div class="queue-header">
            <h2>Patients en attente</h2>
            <div class="queue-count">${queuePatients.size()}</div>
        </div>

        <c:choose>
            <c:when test="${not empty queuePatients}">
                <div class="queue-list">
                    <c:forEach var="patient" items="${queuePatients}" varStatus="status">
                        <div class="queue-item">
                            <div style="display: flex; align-items: center; flex: 1;">
                                <div class="position-badge">${status.index + 1}</div>
                                <div class="patient-info">
                                    <h3>${patient.nom} ${patient.prenom}</h3>
                                    <div class="patient-details">
                                        <span>📋 ${patient.numeroSecuriteSociale}</span>
                                        <span>🕒 ${patient.heureArrivee}</span>
                                        <c:if test="${patient.telephone != null}">
                                            <span>📞 ${patient.telephone}</span>
                                        </c:if>
                                    </div>
                                    <c:if test="${patient.signesVitaux != null}">
                                        <div class="vital-signs">
                                            <c:if test="${patient.signesVitaux.tensionArterielle != null}">
                                                <span><strong>TA:</strong> ${patient.signesVitaux.tensionArterielle}</span>
                                            </c:if>
                                            <c:if test="${patient.signesVitaux.temperatureCorporelle != null}">
                                                <span><strong>T°:</strong> ${patient.signesVitaux.temperatureCorporelle}°C</span>
                                            </c:if>
                                            <c:if test="${patient.signesVitaux.frequenceCardiaque != null}">
                                                <span><strong>FC:</strong> ${patient.signesVitaux.frequenceCardiaque} bpm</span>
                                            </c:if>
                                        </div>
                                    </c:if>
                                </div>
                            </div>
                            <div class="queue-actions">
                                <form method="post" action="${pageContext.request.contextPath}/infirmier/remove-from-queue">
                                    <input type="hidden" name="patientId" value="${patient.id}">
                                    <button type="submit" class="btn btn-danger">Retirer de la file</button>
                                </form>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <div class="empty-state-icon">📋</div>
                    <p>Aucun patient en attente actuellement</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
