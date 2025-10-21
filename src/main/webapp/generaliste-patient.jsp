<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails du patient</title>
    <style>
        * { margin:0; padding:0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background:#f8fafc; color:#0f172a; }
        .navbar { background: linear-gradient(135deg, #0ea5e9, #6366f1); color:white; padding:16px 24px; display:flex; justify-content:space-between; align-items:center; }
        .navbar a { color:white; text-decoration:none; padding:8px 14px; border-radius:8px; }
        .navbar a:hover { background: rgba(255,255,255,0.18); }
        .container { max-width: 1100px; margin: 24px auto; padding: 0 20px; }
        .card { background:white; border-radius:14px; box-shadow: 0 4px 16px rgba(2,6,23,0.08); padding:18px; margin-bottom:16px; }
        h1 { font-size:22px; }
        h2 { font-size:18px; margin-bottom:12px; }
        .grid { display:grid; grid-template-columns: 1fr 1fr; gap: 18px; }
        .row { display:flex; gap:10px; margin:6px 0; }
        .label { width:220px; color:#475569; font-weight:600; }
        .pill { display:inline-block; padding:4px 10px; background:#e2e8f0; border-radius:999px; font-size:12px; color:#334155; }
        .muted { color:#64748b; font-size:14px; }
        input[type="text"], textarea { width:100%; padding:10px; border:2px solid #e2e8f0; border-radius:8px; }
        .btn { padding:10px 14px; border:none; border-radius:8px; cursor:pointer; font-weight:600; margin-right:8px; }
        .btn-primary { background:#3b82f6; color:white; }
        .btn-primary:hover { background:#2563eb; }
        .btn-secondary { background:#64748b; color:white; }
        .btn-secondary:hover { background:#475569; }
        .btn-warning { background:#f59e0b; color:white; }
        .btn-warning:hover { background:#d97706; }
        .section { margin-top: 8px; }
        .consultation-item { border:2px solid #e2e8f0; border-radius:10px; padding:14px; margin-bottom:12px; transition:all 0.2s; }
        .consultation-item:hover { border-color:#cbd5e1; background:#f8fafc; }
        .consultation-header { display:flex; justify-content:space-between; align-items:center; margin-bottom:10px; }
        .consultation-date { font-weight:600; color:#0f172a; }
        .status-badge { padding:4px 12px; border-radius:999px; font-size:12px; font-weight:600; }
        .status-EN_COURS { background:#fef3c7; color:#92400e; }
        .status-TERMINEE { background:#d1fae5; color:#065f46; }
        .status-ANNULEE { background:#fee2e2; color:#991b1b; }
        .consultation-detail { margin:6px 0; }
        .consultation-detail strong { color:#475569; display:inline-block; min-width:160px; }
        .edit-mode { display:none; }
        .edit-mode.active { display:block; }
        .view-mode.hidden { display:none; }
        .header-actions { display:flex; align-items:center; gap:8px; }
        .btn-small { padding:6px 10px; font-size:12px; }
    </style>
</head>
<body>
<nav class="navbar">
    <div>🩺 Détails du patient</div>
    <div>
        <a href="${pageContext.request.contextPath}/generaliste">Retour au tableau de bord</a>
        <a href="${pageContext.request.contextPath}/logout">Se déconnecter</a>
    </div>
</nav>
<div class="container">
    <c:if test="${param.success != null}">
        <div class="card" style="background:#d1fae5; color:#065f46; border-left:4px solid #10b981;">
            ✓ ${param.success}
        </div>
    </c:if>
    <c:if test="${param.error != null}">
        <div class="card" style="background:#fee2e2; color:#991b1b; border-left:4px solid #ef4444;">
            ✗ ${param.error}
        </div>
    </c:if>
    <c:if test="${patient == null}">
        <div class="card">Patient introuvable.</div>
    </c:if>
    <c:if test="${patient != null}">
        <div class="card">
            <div class="header-actions">
                <div style="flex:1;">
                    <h1>${patient.nom} ${patient.prenom}</h1>
                    <p class="muted">Né(e) le ${patient.dateNaissance} • NSS: <span class="pill">${patient.numeroSecuriteSociale}</span></p>
                </div>
                <button class="btn btn-warning" onclick="toggleEditMode()">✏️ Modifier</button>
            </div>
        </div>
        <div class="card">
            <h2>Coordonnées</h2>
            <div class="view-mode" id="coordonneesView">
                <div class="row"><div class="label">Téléphone</div><div>${patient.telephone}</div></div>
                <div class="row"><div class="label">Adresse</div><div>${patient.adresse}</div></div>
                <div class="row"><div class="label">Mutuelle</div><div>${patient.mutuelle}</div></div>
            </div>
            <div class="edit-mode" id="coordonneesEdit">
                <form method="post" action="${pageContext.request.contextPath}/generaliste/update-patient">
                    <input type="hidden" name="patientId" value="${patient.id}">
                    <input type="hidden" name="antecedents" value="${patient.antecedents}">
                    <input type="hidden" name="allergies" value="${patient.allergies}">
                    <input type="hidden" name="traitementsEnCours" value="${patient.traitementsEnCours}">
                    <div class="section">
                        <label>Téléphone</label>
                        <input type="text" name="telephone" value="${patient.telephone}">
                    </div>
                    <div class="section">
                        <label>Adresse</label>
                        <input type="text" name="adresse" value="${patient.adresse}">
                    </div>
                    <div class="section">
                        <label>Mutuelle</label>
                        <input type="text" name="mutuelle" value="${patient.mutuelle}">
                    </div>
                    <div class="section">
                        <button class="btn btn-primary" type="submit">💾 Enregistrer</button>
                        <button class="btn btn-secondary" type="button" onclick="toggleEditMode()">Annuler</button>
                    </div>
                </form>
            </div>
        </div>
        <div class="card">
            <h2>Informations médicales</h2>
            <div class="view-mode" id="medicalView">
                <div class="row"><div class="label">Antécédents</div><div>${patient.antecedents}</div></div>
                <div class="row"><div class="label">Allergies</div><div>${patient.allergies}</div></div>
                <div class="row"><div class="label">Traitements en cours</div><div>${patient.traitementsEnCours}</div></div>
            </div>
            <div class="edit-mode" id="medicalEdit">
                <form method="post" action="${pageContext.request.contextPath}/generaliste/update-patient">
                    <input type="hidden" name="patientId" value="${patient.id}">
                    <input type="hidden" name="telephone" value="${patient.telephone}">
                    <input type="hidden" name="adresse" value="${patient.adresse}">
                    <input type="hidden" name="mutuelle" value="${patient.mutuelle}">
                    <div class="section">
                        <label>Antécédents</label>
                        <textarea name="antecedents" rows="3">${patient.antecedents}</textarea>
                    </div>
                    <div class="section">
                        <label>Allergies</label>
                        <textarea name="allergies" rows="2">${patient.allergies}</textarea>
                    </div>
                    <div class="section">
                        <label>Traitements en cours</label>
                        <textarea name="traitementsEnCours" rows="3">${patient.traitementsEnCours}</textarea>
                    </div>
                    <div class="section">
                        <button class="btn btn-primary" type="submit">💾 Enregistrer</button>
                        <button class="btn btn-secondary" type="button" onclick="toggleEditMode()">Annuler</button>
                    </div>
                </form>
            </div>
        </div>
        <div class="card">
            <h2>Signes vitaux</h2>
            <div class="view-mode" id="vitalSignsView">
                <div class="grid">
                    <div class="section">
                        <div class="row"><div class="label">Tension artérielle</div><div>${patient.signesVitaux.tensionArterielle}</div></div>
                        <div class="row"><div class="label">Fréquence cardiaque</div><div>${patient.signesVitaux.frequenceCardiaque} bpm</div></div>
                        <div class="row"><div class="label">Température</div><div>${patient.signesVitaux.temperatureCorporelle} °C</div></div>
                    </div>
                    <div class="section">
                        <div class="row"><div class="label">Fréquence respiratoire</div><div>${patient.signesVitaux.frequenceRespiratoire} /min</div></div>
                        <div class="row"><div class="label">Poids</div><div>${patient.signesVitaux.poids} kg</div></div>
                        <div class="row"><div class="label">Taille</div><div>${patient.signesVitaux.taille} cm</div></div>
                    </div>
                </div>
            </div>
            <div class="edit-mode" id="vitalSignsEdit">
                <form method="post" action="${pageContext.request.contextPath}/generaliste/update-vital-signs">
                    <input type="hidden" name="patientId" value="${patient.id}">
                    <div class="grid">
                        <div class="section">
                            <label>Tension artérielle</label>
                            <input type="text" name="tensionArterielle" value="${patient.signesVitaux.tensionArterielle}" placeholder="120/80">
                        </div>
                        <div class="section">
                            <label>Fréquence cardiaque (bpm)</label>
                            <input type="text" name="frequenceCardiaque" value="${patient.signesVitaux.frequenceCardiaque}" placeholder="72">
                        </div>
                    </div>
                    <div class="grid">
                        <div class="section">
                            <label>Température (°C)</label>
                            <input type="text" name="temperatureCorporelle" value="${patient.signesVitaux.temperatureCorporelle}" placeholder="37.0">
                        </div>
                        <div class="section">
                            <label>Fréquence respiratoire (/min)</label>
                            <input type="text" name="frequenceRespiratoire" value="${patient.signesVitaux.frequenceRespiratoire}" placeholder="16">
                        </div>
                    </div>
                    <div class="grid">
                        <div class="section">
                            <label>Poids (kg)</label>
                            <input type="text" name="poids" value="${patient.signesVitaux.poids}" placeholder="70">
                        </div>
                        <div class="section">
                            <label>Taille (cm)</label>
                            <input type="text" name="taille" value="${patient.signesVitaux.taille}" placeholder="170">
                        </div>
                    </div>
                    <div class="section">
                        <button class="btn btn-primary" type="submit">💾 Enregistrer</button>
                        <button class="btn btn-secondary" type="button" onclick="toggleEditMode()">Annuler</button>
                    </div>
                </form>
            </div>
        </div>
        <div class="card">
            <h2>📋 Historique des consultations</h2>
            <c:if test="${empty consultations}">
                <p class="muted">Aucune consultation enregistrée pour ce patient.</p>
            </c:if>
            <c:if test="${not empty consultations}">
                <c:forEach var="consultation" items="${consultations}" varStatus="status">
                    <div class="consultation-item">
                        <div class="view-mode" id="consultationView${status.index}">
                            <div class="consultation-header">
                                <div class="consultation-date">
                                    📅 ${consultation.dateConsultation}
                                </div>
                                <div class="header-actions">
                                    <span class="status-badge status-${consultation.statut}">${consultation.statut}</span>
                                    <button class="btn btn-warning btn-small" onclick="toggleConsultationEdit(${status.index})">✏️ Modifier</button>
                                </div>
                            </div>
                            <div class="consultation-detail">
                                <strong>Motif:</strong> ${consultation.motif}
                            </div>
                            <c:if test="${not empty consultation.observations}">
                                <div class="consultation-detail">
                                    <strong>Observations:</strong> ${consultation.observations}
                                </div>
                            </c:if>
                            <c:if test="${not empty consultation.examenClinique}">
                                <div class="consultation-detail">
                                    <strong>Examen clinique:</strong> ${consultation.examenClinique}
                                </div>
                            </c:if>
                            <c:if test="${not empty consultation.symptomes}">
                                <div class="consultation-detail">
                                    <strong>Symptômes:</strong> ${consultation.symptomes}
                                </div>
                            </c:if>
                            <c:if test="${not empty consultation.diagnostic}">
                                <div class="consultation-detail">
                                    <strong>Diagnostic:</strong> ${consultation.diagnostic}
                                </div>
                            </c:if>
                            <c:if test="${not empty consultation.traitement}">
                                <div class="consultation-detail">
                                    <strong>Traitement:</strong> ${consultation.traitement}
                                </div>
                            </c:if>
                            <div class="consultation-detail">
                                <strong>Médecin:</strong> Dr. ${consultation.medecin.nom} ${consultation.medecin.prenom}
                            </div>
                            <div class="consultation-detail">
                                <strong>Coût:</strong> ${consultation.coutConsultation} MAD
                            </div>
                        </div>
                        <div class="edit-mode" id="consultationEdit${status.index}">
                            <form method="post" action="${pageContext.request.contextPath}/generaliste/update-consultation">
                                <input type="hidden" name="consultationId" value="${consultation.id}">
                                <input type="hidden" name="patientId" value="${patient.id}">
                                <div class="section">
                                    <label>Motif</label>
                                    <input type="text" name="motif" value="${consultation.motif}" required>
                                </div>
                                <div class="section">
                                    <label>Observations</label>
                                    <textarea name="observations" rows="2">${consultation.observations}</textarea>
                                </div>
                                <div class="section">
                                    <label>Examen clinique</label>
                                    <textarea name="examenClinique" rows="3">${consultation.examenClinique}</textarea>
                                </div>
                                <div class="section">
                                    <label>Symptômes</label>
                                    <textarea name="symptomes" rows="2">${consultation.symptomes}</textarea>
                                </div>
                                <div class="section">
                                    <label>Diagnostic</label>
                                    <textarea name="diagnostic" rows="3">${consultation.diagnostic}</textarea>
                                </div>
                                <div class="section">
                                    <label>Traitement</label>
                                    <textarea name="traitement" rows="3">${consultation.traitement}</textarea>
                                </div>
                                <div class="section">
                                    <button class="btn btn-primary" type="submit">💾 Enregistrer</button>
                                    <button class="btn btn-secondary" type="button" onclick="toggleConsultationEdit(${status.index})">Annuler</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </c:forEach>
            </c:if>
        </div>
        <div class="card">
            <h2>➕ Créer une consultation</h2>
            <form method="post" action="${pageContext.request.contextPath}/generaliste/create-consultation">
                <input type="hidden" name="patientId" value="${patient.id}">
                <div class="grid">
                    <div class="section">
                        <label>Motif</label>
                        <input type="text" name="motif" required placeholder="Motif de consultation">
                    </div>
                    <div class="section">
                        <label>Observations</label>
                        <input type="text" name="observations" placeholder="Observations initiales">
                    </div>
                </div>
                <div class="section">
                    <button class="btn btn-primary" type="submit">Créer la consultation</button>
                </div>
            </form>
        </div>
    </c:if>
</div>
<script>
    function toggleEditMode() {
        const editModes = document.querySelectorAll('.edit-mode');
        const viewModes = document.querySelectorAll('.view-mode');
        
        editModes.forEach(el => el.classList.toggle('active'));
        viewModes.forEach(el => el.classList.toggle('hidden'));
    }

    function toggleConsultationEdit(index) {
        const viewMode = document.getElementById('consultationView' + index);
        const editMode = document.getElementById('consultationEdit' + index);
        
        viewMode.classList.toggle('hidden');
        editMode.classList.toggle('active');
    }
</script>
</body>
</html>