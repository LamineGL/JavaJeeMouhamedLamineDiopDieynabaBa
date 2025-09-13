<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Contrats</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<%@ include file="../../navbar/navbar.jsp" %>

<div class="container mt-4">

    <!-- En-tête -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h2>
                        <i class="fas fa-file-contract me-2"></i>
                        <c:choose>
                            <c:when test="${currentUser.role == 'ADMIN'}">
                                Tous les Contrats de Location
                            </c:when>
                            <c:when test="${currentUser.role == 'PROPRIETAIRE'}">
                                Contrats de Mes Propriétés
                            </c:when>
                            <c:when test="${currentUser.role == 'LOCATAIRE'}">
                                Mes Contrats de Location
                            </c:when>
                        </c:choose>
                    </h2>
                    <p class="text-muted">
                        ${welcomeMessage}
                        <span class="badge bg-secondary ms-2">${not empty contrats ? contrats.size() : 0} contrat(s)</span>
                    </p>
                </div>
                <!-- Bouton Nouveau Contrat (Admin/Propriétaires) -->
                <c:if test="${currentUser.role == 'ADMIN' || currentUser.role == 'PROPRIETAIRE'}">
                    <a href="contrats?action=add" class="btn btn-primary">
                        <i class="fas fa-plus me-1"></i>Nouveau Contrat
                    </a>
                </c:if>
            </div>
        </div>
    </div>

    <!-- Statistiques -->
    <c:if test="${not empty stats}">
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="card bg-success text-white">
                    <div class="card-body text-center">
                        <h3>${stats['ACTIF']}</h3>
                        <p class="mb-0">Contrats Actifs</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card bg-warning text-dark">
                    <div class="card-body text-center">
                        <h3>${stats['EXPIRE']}</h3>
                        <p class="mb-0">Expirés</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card bg-danger text-white">
                    <div class="card-body text-center">
                        <h3>${stats['RESILIE']}</h3>
                        <p class="mb-0">Résiliés</p>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card bg-info text-white">
                    <div class="card-body text-center">
                        <h3>${not empty contrats ? contrats.size() : 0}</h3>
                        <p class="mb-0">Total</p>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

    <!-- Messages -->
    <c:if test="${not empty sessionScope.successMessage}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle me-2"></i>
                ${sessionScope.successMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            <c:remove var="successMessage" scope="session" />
        </div>
    </c:if>

    <c:if test="${not empty sessionScope.errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fas fa-exclamation-triangle me-2"></i>
                ${sessionScope.errorMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            <c:remove var="errorMessage" scope="session" />
        </div>
    </c:if>

    <!-- Tableau des contrats -->
    <div class="card shadow-sm">
        <div class="card-body">
            <c:choose>
                <c:when test="${not empty contrats}">
                    <div class="table-responsive">

                        <!-- Tableau pour LOCATAIRE -->
                        <c:if test="${currentUser.role == 'LOCATAIRE'}">
                            <table class="table table-hover">
                                <thead class="table-dark">
                                <tr>
                                    <th><i class="fas fa-hashtag"></i> ID</th>
                                    <th><i class="fas fa-door-open"></i> Unité</th>
                                    <th><i class="fas fa-building"></i> Immeuble</th>
                                    <th><i class="fas fa-user-tie"></i> Propriétaire</th>
                                    <th><i class="fas fa-calendar"></i> Période</th>
                                    <th><i class="fas fa-money-bill"></i> Loyer</th>
                                    <th><i class="fas fa-shield-alt"></i> Caution</th>
                                    <th><i class="fas fa-info-circle"></i> Statut</th>
                                    <th><i class="fas fa-cog"></i> Actions</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="contrat" items="${contrats}" varStatus="status">
                                    <tr>
                                        <!-- ID -->
                                        <td>
                                            <span class="badge bg-secondary">${contrat.id}</span>
                                        </td>

                                        <!-- Unité -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty contrat.unite}">
                                                    <div>
                                                        <strong>Unité N° ${contrat.unite.numeroUnite}</strong>
                                                        <br><small class="text-muted">
                                                            ${contrat.unite.nombrePiece} pièces - ${contrat.unite.superficie} m²
                                                    </small>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <em class="text-muted">Unité supprimée</em>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Immeuble -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty contrat.unite && not empty contrat.unite.immeuble}">
                                                    <div>
                                                        <strong>${contrat.unite.immeuble.nom}</strong>
                                                        <br><small class="text-muted">${contrat.unite.immeuble.adresse}</small>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <em class="text-muted">Non disponible</em>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Propriétaire -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty contrat.unite && not empty contrat.unite.immeuble && not empty contrat.unite.immeuble.proprietaire}">
                                                    <div>
                                                            ${contrat.unite.immeuble.proprietaire.prenom}
                                                            ${contrat.unite.immeuble.proprietaire.nom}
                                                        <br><small class="text-muted">${contrat.unite.immeuble.proprietaire.email}</small>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <em class="text-muted">Non renseigné</em>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Période -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty contrat.dateDebut && not empty contrat.dateFin}">
                                                    <div>
                                                        <strong>Du :</strong> ${contrat.dateDebut}
                                                        <br>
                                                        <strong>Au :</strong> ${contrat.dateFin}
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <em class="text-muted">Dates non définies</em>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Loyer -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty contrat.unite && not empty contrat.unite.loyerMensuel}">
                                                    <strong>
                                                        <fmt:formatNumber value="${contrat.unite.loyerMensuel}"
                                                                          type="number" groupingUsed="true" /> FCFA
                                                    </strong>
                                                </c:when>
                                                <c:otherwise>
                                                    <em class="text-muted">Non défini</em>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Caution -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${contrat.caution > 0}">
                                                    <fmt:formatNumber value="${contrat.caution}"
                                                                      type="number" groupingUsed="true" /> FCFA
                                                </c:when>
                                                <c:otherwise>
                                                    <em class="text-muted">-</em>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Statut -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${contrat.statut == 'ACTIF'}">
                                                    <span class="badge bg-success">
                                                        <i class="fas fa-check me-1"></i>Actif
                                                    </span>
                                                </c:when>
                                                <c:when test="${contrat.statut == 'EXPIRE'}">
                                                    <span class="badge bg-warning text-dark">
                                                        <i class="fas fa-clock me-1"></i>Expiré
                                                    </span>
                                                </c:when>
                                                <c:when test="${contrat.statut == 'RESILIE'}">
                                                    <span class="badge bg-danger">
                                                        <i class="fas fa-times me-1"></i>Résilié
                                                    </span>
                                                </c:when>
                                                <c:when test="${contrat.statut == 'SUSPENDU'}">
                                                    <span class="badge bg-secondary">
                                                        <i class="fas fa-pause me-1"></i>Suspendu
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-light text-dark">${contrat.statut}</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Actions -->
                                        <td>
                                            <div class="btn-group btn-group-sm" role="group">
                                                <a href="contrats?action=view&id=${contrat.id}"
                                                   class="btn btn-outline-info" title="Voir les détails">
                                                    <i class="fas fa-eye"></i>
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </c:if>

                        <!-- Tableau pour ADMIN et PROPRIETAIRE -->
                        <c:if test="${currentUser.role == 'ADMIN' || currentUser.role == 'PROPRIETAIRE'}">
                            <table class="table table-hover">
                                <thead class="table-dark">
                                <tr>
                                    <th><i class="fas fa-hashtag"></i> ID</th>
                                    <th><i class="fas fa-user"></i> Locataire</th>
                                    <th><i class="fas fa-door-open"></i> Unité</th>
                                    <th><i class="fas fa-building"></i> Immeuble</th>
                                    <th><i class="fas fa-calendar"></i> Période</th>
                                    <th><i class="fas fa-money-bill"></i> Loyer</th>
                                    <th><i class="fas fa-shield-alt"></i> Caution</th>
                                    <th><i class="fas fa-info-circle"></i> Statut</th>
                                    <th><i class="fas fa-cog"></i> Actions</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="contrat" items="${contrats}" varStatus="status">
                                    <tr>
                                        <!-- ID -->
                                        <td>
                                            <span class="badge bg-secondary">${contrat.id}</span>
                                        </td>

                                        <!-- Locataire -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty contrat.locataire && not empty contrat.locataire.user}">
                                                    <div>
                                                        <strong>${contrat.locataire.user.prenom} ${contrat.locataire.user.nom}</strong>
                                                        <br><small class="text-muted">${contrat.locataire.user.email}</small>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <em class="text-muted">Non assigné</em>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Unité -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty contrat.unite}">
                                                    <div>
                                                        <strong>Unité N° ${contrat.unite.numeroUnite}</strong>
                                                        <br><small class="text-muted">
                                                            ${contrat.unite.nombrePiece} pièces - ${contrat.unite.superficie} m²
                                                    </small>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <em class="text-muted">Unité supprimée</em>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Immeuble -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty contrat.unite && not empty contrat.unite.immeuble}">
                                                    <div>
                                                        <strong>${contrat.unite.immeuble.nom}</strong>
                                                        <br><small class="text-muted">${contrat.unite.immeuble.adresse}</small>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <em class="text-muted">Non disponible</em>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Période -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty contrat.dateDebut && not empty contrat.dateFin}">
                                                    <div>
                                                        <strong>Du :</strong> ${contrat.dateDebut}
                                                        <br>
                                                        <strong>Au :</strong> ${contrat.dateFin}
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <em class="text-muted">Dates non définies</em>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Loyer -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty contrat.unite && not empty contrat.unite.loyerMensuel}">
                                                    <strong>
                                                        <fmt:formatNumber value="${contrat.unite.loyerMensuel}"
                                                                          type="number" groupingUsed="true" /> FCFA
                                                    </strong>
                                                </c:when>
                                                <c:otherwise>
                                                    <em class="text-muted">Non défini</em>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Caution -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${contrat.caution > 0}">
                                                    <fmt:formatNumber value="${contrat.caution}"
                                                                      type="number" groupingUsed="true" /> FCFA
                                                </c:when>
                                                <c:otherwise>
                                                    <em class="text-muted">-</em>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Statut -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${contrat.statut == 'ACTIF'}">
                                                    <span class="badge bg-success">
                                                        <i class="fas fa-check me-1"></i>Actif
                                                    </span>
                                                </c:when>
                                                <c:when test="${contrat.statut == 'EXPIRE'}">
                                                    <span class="badge bg-warning text-dark">
                                                        <i class="fas fa-clock me-1"></i>Expiré
                                                    </span>
                                                </c:when>
                                                <c:when test="${contrat.statut == 'RESILIE'}">
                                                    <span class="badge bg-danger">
                                                        <i class="fas fa-times me-1"></i>Résilié
                                                    </span>
                                                </c:when>
                                                <c:when test="${contrat.statut == 'SUSPENDU'}">
                                                    <span class="badge bg-secondary">
                                                        <i class="fas fa-pause me-1"></i>Suspendu
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-light text-dark">${contrat.statut}</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Actions -->
                                        <td>
                                            <div class="btn-group btn-group-sm" role="group">
                                                <a href="contrats?action=view&id=${contrat.id}"
                                                   class="btn btn-outline-info" title="Voir les détails">
                                                    <i class="fas fa-eye"></i>
                                                </a>

                                                <!-- Actions admin/propriétaire -->
                                                <c:if test="${currentUser.role == 'ADMIN' ||
                                                             (currentUser.role == 'PROPRIETAIRE' &&
                                                              not empty contrat.unite &&
                                                              not empty contrat.unite.immeuble &&
                                                              not empty contrat.unite.immeuble.proprietaire &&
                                                              contrat.unite.immeuble.proprietaire.id == currentUser.id)}">

                                                    <a href="contrats?action=edit&id=${contrat.id}"
                                                       class="btn btn-outline-warning" title="Modifier">
                                                        <i class="fas fa-edit"></i>
                                                    </a>

                                                    <!-- Supprimer (Admin uniquement) -->
                                                    <c:if test="${currentUser.role == 'ADMIN'}">
                                                        <a href="contrats?action=delete&id=${contrat.id}"
                                                           class="btn btn-outline-danger" title="Supprimer"
                                                           onclick="return confirm('Supprimer ce contrat définitivement ?')">
                                                            <i class="fas fa-trash"></i>
                                                        </a>
                                                    </c:if>
                                                </c:if>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </c:if>
                    </div>

                </c:when>
                <c:otherwise>
                    <!-- Message si vide -->
                    <div class="text-center py-5">
                        <i class="fas fa-file-contract fa-4x text-muted mb-3"></i>
                        <h4 class="text-muted">Aucun contrat trouvé</h4>
                        <p class="text-muted">
                            <c:choose>
                                <c:when test="${currentUser.role == 'LOCATAIRE'}">
                                    Vous n'avez pas encore de contrat de location.
                                </c:when>
                                <c:when test="${currentUser.role == 'PROPRIETAIRE'}">
                                    Aucun contrat pour vos propriétés.
                                </c:when>
                                <c:otherwise>
                                    Aucun contrat enregistré dans le système.
                                </c:otherwise>
                            </c:choose>
                        </p>
                        <c:if test="${currentUser.role == 'ADMIN' || currentUser.role == 'PROPRIETAIRE'}">
                            <a href="contrats?action=add" class="btn btn-primary">
                                <i class="fas fa-plus me-1"></i>Créer le premier contrat
                            </a>
                        </c:if>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<!-- Scripts JavaScript -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        // Auto-masquage des alertes après 5 secondes
        const alerts = document.querySelectorAll('.alert');
        alerts.forEach(function(alert) {
            setTimeout(function() {
                if (alert.parentNode) {
                    const bsAlert = new bootstrap.Alert(alert);
                    bsAlert.close();
                }
            }, 5000);
        });
    });
</script>

</body>
</html>