<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Demandes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<%@include file="../../navbar/navbar.jsp"%>

<div class="container mt-4">

    <!-- DEBUG - à supprimer après résolution -->
    <div class="alert alert-info">
        <h6>DEBUG INFO</h6>
        <p><strong>User connecté:</strong> ${sessionScope.user.nom} (${sessionScope.user.role})</p>
        <p><strong>Nombre de demandes:</strong> ${demandeLocations.size()}</p>
        <p><strong>demandeLocations vide?</strong> ${empty demandeLocations}</p>
    </div>

    <!-- En-tête -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h2>
                        <i class="fas fa-file-alt me-2"></i>
                        <c:choose>
                            <c:when test="${sessionScope.user.role == 'ADMIN'}">
                                Toutes les Demandes
                            </c:when>
                            <c:when test="${sessionScope.user.role == 'PROPRIETAIRE'}">
                                Demandes pour Mes Propriétés
                            </c:when>
                            <c:when test="${sessionScope.user.role == 'LOCATAIRE'}">
                                Mes Demandes
                            </c:when>
                            <c:otherwise>
                                Gestion des Demandes
                            </c:otherwise>
                        </c:choose>
                    </h2>
                    <p class="text-muted">
                        ${demandeLocations.size()} demande(s) trouvée(s)
                    </p>
                </div>

                <c:if test="${sessionScope.user.role == 'LOCATAIRE'}">
                    <a href="unite" class="btn btn-primary">
                        <i class="fas fa-plus me-1"></i>Rechercher un logement
                    </a>
                </c:if>
            </div>
        </div>
    </div>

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

    <!-- Tableau des demandes -->
    <div class="card shadow-sm">
        <div class="card-body">
            <c:choose>
                <c:when test="${not empty demandeLocations}">
                    <div class="table-responsive">
                        <table class="table table-hover">
                            <thead class="table-dark">
                            <tr>
                                <th><i class="fas fa-hashtag"></i> ID</th>
                                <c:if test="${sessionScope.user.role != 'LOCATAIRE'}">
                                    <th><i class="fas fa-user"></i> Demandeur</th>
                                </c:if>
                                <th><i class="fas fa-door-open"></i> Unité</th>
                                <th><i class="fas fa-building"></i> Immeuble</th>
                                <c:if test="${sessionScope.user.role == 'LOCATAIRE'}">
                                    <th><i class="fas fa-user-tie"></i> Propriétaire</th>
                                </c:if>
                                <th><i class="fas fa-info-circle"></i> Statut</th>
                                <th><i class="fas fa-comment"></i> Motif</th>
                                <th><i class="fas fa-cog"></i> Actions</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="demande" items="${demandeLocations}" varStatus="status">
                                <tr>
                                    <td>
                                        <span class="badge bg-secondary">${demande.id}</span>
                                    </td>

                                    <!-- Demandeur (pas pour les locataires) -->
                                    <c:if test="${sessionScope.user.role != 'LOCATAIRE'}">
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty demande.locataire && not empty demande.locataire.user}">
                                                    <div>
                                                        <strong>${demande.locataire.user.prenom} ${demande.locataire.user.nom}</strong>
                                                        <br><small class="text-muted">${demande.locataire.user.email}</small>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <em class="text-muted">Utilisateur supprimé</em>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </c:if>

                                    <!-- Unité -->
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty demande.uniteLocation}">
                                                <div>
                                                    <strong>Unité N° ${demande.uniteLocation.numeroUnite}</strong>
                                                    <br><small class="text-muted">
                                                        ${demande.uniteLocation.nombrePiece} pièces -
                                                        ${demande.uniteLocation.superficie} m²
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
                                            <c:when test="${not empty demande.uniteLocation && not empty demande.uniteLocation.immeuble}">
                                                <div>
                                                    <strong>${demande.uniteLocation.immeuble.nom}</strong>
                                                    <br><small class="text-muted">${demande.uniteLocation.immeuble.adresse}</small>
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <em class="text-muted">Immeuble non disponible</em>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <!-- Propriétaire (pour les locataires seulement) -->
                                    <c:if test="${sessionScope.user.role == 'LOCATAIRE'}">
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty demande.uniteLocation && not empty demande.uniteLocation.immeuble && not empty demande.uniteLocation.immeuble.proprietaire}">
                                                    <div>
                                                            ${demande.uniteLocation.immeuble.proprietaire.prenom}
                                                            ${demande.uniteLocation.immeuble.proprietaire.nom}
                                                        <br><small class="text-muted">${demande.uniteLocation.immeuble.proprietaire.email}</small>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <em class="text-muted">Non renseigné</em>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </c:if>

                                    <!-- Statut -->
                                    <td>
                                        <c:choose>
                                            <c:when test="${demande.status == 'EN_ATTENTE'}">
                                                <span class="badge bg-warning text-dark">
                                                    <i class="fas fa-clock me-1"></i>En attente
                                                </span>
                                            </c:when>
                                            <c:when test="${demande.status == 'ACCEPTEE'}">
                                                <span class="badge bg-success">
                                                    <i class="fas fa-check me-1"></i>Acceptée
                                                </span>
                                            </c:when>
                                            <c:when test="${demande.status == 'REJETE'}">
                                                <span class="badge bg-danger">
                                                    <i class="fas fa-times me-1"></i>Rejetée
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-secondary">${demande.status}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <!-- Motif -->
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty demande.motif && demande.motif.trim() != ''}">
                                                <span class="text-truncate d-inline-block" style="max-width: 150px;"
                                                      title="${demande.motif}">
                                                        ${demande.motif}
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <em class="text-muted">-</em>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <!-- Actions -->
                                    <td>
                                        <div class="btn-group btn-group-sm" role="group">

                                            <!-- Actions pour Admin et Propriétaire -->
                                            <c:if test="${sessionScope.user.role == 'ADMIN' ||
                                                         (sessionScope.user.role == 'PROPRIETAIRE' &&
                                                          not empty demande.uniteLocation &&
                                                          not empty demande.uniteLocation.immeuble &&
                                                          not empty demande.uniteLocation.immeuble.proprietaire &&
                                                          demande.uniteLocation.immeuble.proprietaire.id == sessionScope.user.id)}">

                                                <c:if test="${demande.status == 'EN_ATTENTE'}">
                                                    <!-- Accepter -->
                                                    <form method="POST" action="demandeLocation" style="display: inline;">
                                                        <input type="hidden" name="action" value="update">
                                                        <input type="hidden" name="demandeId" value="${demande.id}">
                                                        <input type="hidden" name="status" value="ACCEPTEE">
                                                        <button type="submit" class="btn btn-success btn-sm"
                                                                onclick="return confirm('Accepter cette demande ?')">
                                                            <i class="fas fa-check"></i>
                                                        </button>
                                                    </form>

                                                    <!-- Rejeter -->
                                                    <button type="button" class="btn btn-danger btn-sm"
                                                            data-bs-toggle="modal" data-bs-target="#rejectModal"
                                                            data-demande-id="${demande.id}">
                                                        <i class="fas fa-times"></i>
                                                    </button>
                                                </c:if>
                                            </c:if>

                                            <!-- Voir détails (pour tous) -->
                                            <button type="button" class="btn btn-info btn-sm"
                                                    data-bs-toggle="modal" data-bs-target="#detailModal"
                                                    data-demande-id="${demande.id}"
                                                    data-demande-status="${demande.status}"
                                                    data-demande-motif="${demande.motif}"
                                                    data-user-nom="${demande.locataire.user.prenom} ${demande.locataire.user.nom}"
                                                    data-user-email="${demande.locataire.user.email}"
                                                    data-unite-numero="${demande.uniteLocation.numeroUnite}"
                                                    data-unite-pieces="${demande.uniteLocation.nombrePiece}"
                                                    data-unite-superficie="${demande.uniteLocation.superficie}"
                                                    data-unite-loyer="${demande.uniteLocation.loyerMensuel}"
                                                    data-immeuble-nom="${demande.uniteLocation.immeuble.nom}"
                                                    data-immeuble-adresse="${demande.uniteLocation.immeuble.adresse}">
                                                <i class="fas fa-eye"></i>
                                            </button>

                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <!-- Pagination simple -->
                    <nav class="mt-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <small class="text-muted">
                                    ${demandeLocations.size()} demande(s) affichée(s)
                            </small>
                        </div>
                    </nav>

                </c:when>
                <c:otherwise>
                    <!-- Message si aucune demande -->
                    <div class="text-center py-5">
                        <i class="fas fa-inbox fa-4x text-muted mb-3"></i>
                        <h4 class="text-muted">Aucune demande trouvée</h4>
                        <p class="text-muted">
                            <c:choose>
                                <c:when test="${sessionScope.user.role == 'LOCATAIRE'}">
                                    Vous n'avez pas encore fait de demande de location.
                                </c:when>
                                <c:when test="${sessionScope.user.role == 'PROPRIETAIRE'}">
                                    Aucune demande n'a été faite pour vos propriétés.
                                </c:when>
                                <c:otherwise>
                                    Aucune demande de location dans le système.
                                </c:otherwise>
                            </c:choose>
                        </p>

                        <c:if test="${sessionScope.user.role == 'LOCATAIRE'}">
                            <a href="unite" class="btn btn-primary">
                                <i class="fas fa-search me-1"></i>Rechercher un logement
                            </a>
                        </c:if>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<!-- Modal de rejet -->
<div class="modal fade" id="rejectModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="fas fa-times-circle text-danger me-2"></i>Rejeter la demande
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST" action="demandeLocation">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="status" value="REJETE">
                <input type="hidden" name="demandeId" id="rejectDemandeId">

                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Motif du rejet <span class="text-danger">*</span></label>
                        <textarea name="motif" class="form-control" rows="3" required
                                  placeholder="Veuillez expliquer pourquoi vous rejetez cette demande..."></textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                        <i class="fas fa-arrow-left me-1"></i>Annuler
                    </button>
                    <button type="submit" class="btn btn-danger">
                        <i class="fas fa-times me-1"></i>Rejeter la demande
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal de détails -->
<div class="modal fade" id="detailModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="fas fa-info-circle me-2"></i>Détails de la demande
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="row">
                    <div class="col-md-6">
                        <h6><i class="fas fa-user me-1"></i>Informations du demandeur</h6>
                        <p><strong>Nom :</strong> <span id="modalUserName"></span></p>
                        <p><strong>Email :</strong> <span id="modalUserEmail"></span></p>
                    </div>
                    <div class="col-md-6">
                        <h6><i class="fas fa-door-open me-1"></i>Informations de l'unité</h6>
                        <p><strong>Unité N° :</strong> <span id="modalUniteNumero"></span></p>
                        <p><strong>Pièces :</strong> <span id="modalUnitePieces"></span></p>
                        <p><strong>Superficie :</strong> <span id="modalUniteSuperficie"></span> m²</p>
                        <p><strong>Loyer :</strong> <span id="modalUniteLoyer"></span> FCFA</p>
                    </div>
                </div>
                <div class="row mt-3">
                    <div class="col-12">
                        <h6><i class="fas fa-building me-1"></i>Immeuble</h6>
                        <p><strong>Nom :</strong> <span id="modalImmeubleNom"></span></p>
                        <p><strong>Adresse :</strong> <span id="modalImmeubleAdresse"></span></p>
                    </div>
                </div>
                <div class="row mt-3">
                    <div class="col-12">
                        <h6><i class="fas fa-comment me-1"></i>Statut et motif</h6>
                        <p><strong>Statut :</strong> <span id="modalStatus" class="badge"></span></p>
                        <p><strong>Motif :</strong> <span id="modalMotif"></span></p>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="fas fa-times me-1"></i>Fermer
                </button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Modal de rejet
    const rejectModal = document.getElementById('rejectModal');
    if (rejectModal) {
        rejectModal.addEventListener('show.bs.modal', function(event) {
            const button = event.relatedTarget;
            const demandeId = button.getAttribute('data-demande-id');
            document.getElementById('rejectDemandeId').value = demandeId;
        });
    }

    // Modal de détails
    const detailModal = document.getElementById('detailModal');
    if (detailModal) {
        detailModal.addEventListener('show.bs.modal', function(event) {
            const button = event.relatedTarget;

            // Récupérer les données
            const status = button.getAttribute('data-demande-status');
            const motif = button.getAttribute('data-demande-motif');
            const userName = button.getAttribute('data-user-nom');
            const userEmail = button.getAttribute('data-user-email');
            const uniteNumero = button.getAttribute('data-unite-numero');
            const unitePieces = button.getAttribute('data-unite-pieces');
            const uniteSuperficie = button.getAttribute('data-unite-superficie');
            const uniteLoyer = button.getAttribute('data-unite-loyer');
            const immeubleNom = button.getAttribute('data-immeuble-nom');
            const immeubleAdresse = button.getAttribute('data-immeuble-adresse');

            // Remplir la modal
            document.getElementById('modalUserName').textContent = userName || 'Non disponible';
            document.getElementById('modalUserEmail').textContent = userEmail || 'Non disponible';
            document.getElementById('modalUniteNumero').textContent = uniteNumero || 'Non disponible';
            document.getElementById('modalUnitePieces').textContent = unitePieces || 'Non disponible';
            document.getElementById('modalUniteSuperficie').textContent = uniteSuperficie || 'Non disponible';
            document.getElementById('modalUniteLoyer').textContent = uniteLoyer ? new Intl.NumberFormat('fr-FR').format(uniteLoyer) : 'Non disponible';
            document.getElementById('modalImmeubleNom').textContent = immeubleNom || 'Non disponible';
            document.getElementById('modalImmeubleAdresse').textContent = immeubleAdresse || 'Non disponible';
            document.getElementById('modalMotif').textContent = motif || 'Aucun motif renseigné';

            // Statut avec couleur
            const statusElement = document.getElementById('modalStatus');
            statusElement.textContent = status;
            statusElement.className = 'badge ';
            switch(status) {
                case 'EN_ATTENTE':
                    statusElement.className += 'bg-warning text-dark';
                    break;
                case 'ACCEPTE':
                    statusElement.className += 'bg-success';
                    break;
                case 'REJETE':
                    statusElement.className += 'bg-danger';
                    break;
                default:
                    statusElement.className += 'bg-secondary';
            }
        });
    }
</script>

</body>
</html>