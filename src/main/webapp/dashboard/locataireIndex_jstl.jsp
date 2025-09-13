<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rechercher un Logement</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .unit-card {
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border: none;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .unit-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }

        .unit-image {
            height: 200px;
            object-fit: cover;
            transition: transform 0.3s ease;
        }

        .unit-card:hover .unit-image {
            transform: scale(1.05);
        }

        .no-image-placeholder {
            height: 200px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            text-align: center;
        }

        .badge-available {
            position: absolute;
            top: 10px;
            right: 10px;
            z-index: 2;
        }

        .price-highlight {
            background: linear-gradient(135deg, #28a745, #20c997);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            font-weight: bold;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
        }

        .feature-box {
            background: #f8f9fa;
            border: 1px solid #dee2e6;
            border-radius: 8px;
            padding: 15px;
            text-align: center;
            transition: background-color 0.3s ease;
        }

        .feature-box:hover {
            background: #e9ecef;
        }

        .search-filters {
            background: linear-gradient(135deg, #f8f9fa, #e9ecef);
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
        }

        .modal-image {
            max-height: 300px;
            width: 100%;
            object-fit: cover;
            border-radius: 10px;
        }

        .welcome-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 40px 0;
            border-radius: 15px;
            margin-bottom: 30px;
        }
    </style>
</head>
<body class="bg-light">

<%@ include file="/navbar/navbar.jsp" %>

<div class="container mt-4">

    <!-- En-tête de bienvenue -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="welcome-header text-center">
                <h2><i class="fas fa-home me-2"></i>Bienvenue, ${sessionScope.user.prenom} ${sessionScope.user.nom}</h2>
                <p class="mb-0">Découvrez les logements disponibles et trouvez votre futur chez-vous</p>
            </div>
        </div>
    </div>

    <!-- Filtres de recherche -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="search-filters">
                <h5 class="mb-3"><i class="fas fa-filter me-2"></i>Filtres de recherche</h5>
                <form method="GET" action="unite" class="row g-3">
                    <div class="col-md-3">
                        <label class="form-label"><i class="fas fa-search me-1"></i>Rechercher</label>
                        <input type="text" name="searchNumero" class="form-control"
                               placeholder="Numéro d'unité..." value="${param.searchNumero}">
                    </div>
                    <div class="col-md-2">
                        <label class="form-label"><i class="fas fa-door-open me-1"></i>Pièces min</label>
                        <select name="piecesMin" class="form-select">
                            <option value="">Toutes</option>
                            <option value="1" ${param.piecesMin == '1' ? 'selected' : ''}>1+</option>
                            <option value="2" ${param.piecesMin == '2' ? 'selected' : ''}>2+</option>
                            <option value="3" ${param.piecesMin == '3' ? 'selected' : ''}>3+</option>
                            <option value="4" ${param.piecesMin == '4' ? 'selected' : ''}>4+</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label"><i class="fas fa-money-bill me-1"></i>Loyer max</label>
                        <select name="loyerMax" class="form-select">
                            <option value="">Tous</option>
                            <option value="100000" ${param.loyerMax == '100000' ? 'selected' : ''}>100,000 FCFA</option>
                            <option value="200000" ${param.loyerMax == '200000' ? 'selected' : ''}>200,000 FCFA</option>
                            <option value="300000" ${param.loyerMax == '300000' ? 'selected' : ''}>300,000 FCFA</option>
                            <option value="500000" ${param.loyerMax == '500000' ? 'selected' : ''}>500,000 FCFA</option>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label"><i class="fas fa-map-marker-alt me-1"></i>Quartier</label>
                        <input type="text" name="quartier" class="form-control"
                               placeholder="Nom du quartier..." value="${param.quartier}">
                    </div>
                    <div class="col-md-2 d-flex align-items-end">
                        <button type="submit" class="btn btn-primary w-100">
                            <i class="fas fa-search me-1"></i>Rechercher
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Nombre de résultats -->
    <div class="row mb-3">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <h5 class="mb-0">
                <i class="fas fa-building me-2"></i>
                ${not empty unite ? unite.size() : 0} logement(s) disponible(s)
                <c:if test="${not empty param.searchNumero}">
                    pour "${param.searchNumero}"
                </c:if>
            </h5>
            <c:if test="${not empty param.searchNumero}">
                <a href="unite" class="btn btn-outline-secondary btn-sm">
                    <i class="fas fa-times me-1"></i>Effacer les filtres
                </a>
            </c:if>
        </div>
    </div>

    <!-- Messages -->
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle me-2"></i>${successMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fas fa-exclamation-triangle me-2"></i>${errorMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- Cards des unités -->
    <div class="row">
        <c:choose>
            <c:when test="${not empty unite}">
                <c:forEach var="u" items="${unite}">
                    <div class="col-md-6 col-lg-4 mb-4">
                        <div class="card unit-card h-100">
                            <div class="position-relative overflow-hidden">
                                <!-- Badge disponible -->
                                <span class="badge bg-success badge-available">
                                    <i class="fas fa-check me-1"></i>Disponible
                                </span>

                                <!-- Image de l'unité ou placeholder -->
                                <c:choose>
                                    <c:when test="${not empty u.image}">
                                        <img src="images/unites/${u.image}"
                                             class="card-img-top unit-image"
                                             alt="Unité ${u.numeroUnite}"
                                             loading="lazy">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="no-image-placeholder">
                                            <div>
                                                <i class="fas fa-home" style="font-size: 3rem; opacity: 0.7;"></i>
                                                <p class="mb-0 mt-2">Unité N° ${u.numeroUnite}</p>
                                            </div>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="card-body d-flex flex-column">
                                <!-- Titre et infos principales -->
                                <div class="mb-3">
                                    <h5 class="card-title">
                                        <i class="fas fa-door-open me-2 text-primary"></i>
                                        Unité N° ${u.numeroUnite}
                                    </h5>
                                    <h6 class="text-muted">
                                        <i class="fas fa-building me-1"></i>${u.immeuble.nom}
                                    </h6>
                                    <p class="text-muted mb-0">
                                        <i class="fas fa-map-marker-alt me-1"></i>${u.immeuble.adresse}
                                    </p>
                                </div>

                                <!-- Caractéristiques -->
                                <div class="features-grid mb-3">
                                    <div class="feature-box">
                                        <i class="fas fa-door-open text-primary mb-2"></i><br>
                                        <strong>${u.nombrePiece}</strong><br>
                                        <small>Pièces</small>
                                    </div>
                                    <div class="feature-box">
                                        <i class="fas fa-expand-arrows-alt text-info mb-2"></i><br>
                                        <strong>${u.superficie}</strong><br>
                                        <small>m²</small>
                                    </div>
                                    <div class="feature-box">
                                        <i class="fas fa-home text-success mb-2"></i><br>
                                        <strong>Louer</strong><br>
                                        <small>Disponible</small>
                                    </div>
                                </div>

                                <!-- Description et équipements -->
                                <div class="mb-3 flex-grow-1">
                                    <c:if test="${not empty u.immeuble.equipements}">
                                        <div class="mb-2">
                                            <small class="text-muted">
                                                <i class="fas fa-tools me-1"></i><strong>Équipements :</strong>
                                                    ${u.immeuble.equipements.length() > 50 ?
                                                            u.immeuble.equipements.substring(0, 50).concat('...') :
                                                            u.immeuble.equipements}
                                            </small>
                                        </div>
                                    </c:if>
                                    <c:if test="${not empty u.immeuble.description}">
                                        <p class="text-muted small">
                                            <i class="fas fa-info-circle me-1"></i>
                                                ${u.immeuble.description.length() > 80 ?
                                                        u.immeuble.description.substring(0, 80).concat('...') :
                                                        u.immeuble.description}
                                        </p>
                                    </c:if>
                                </div>

                                <!-- Prix et boutons -->
                                <div class="mt-auto">
                                    <div class="text-center mb-3">
                                        <h3 class="price-highlight mb-1">
                                            <fmt:formatNumber value="${u.loyerMensuel}" pattern="#,##0" />
                                            <small class="text-muted">FCFA/mois</small>
                                        </h3>
                                    </div>

                                    <div class="d-grid gap-2">
                                        <!-- Formulaire de réservation -->
                                        <form method="POST" action="demandeLocation" style="margin: 0;">
                                            <input type="hidden" name="action" value="add">
                                            <input type="hidden" name="uniteId" value="${u.id}">
                                            <button type="submit" class="btn btn-primary w-100">
                                                <i class="fas fa-bookmark me-1"></i>Réserver maintenant
                                            </button>
                                        </form>

                                        <button type="button" class="btn btn-outline-info btn-sm"
                                                data-bs-toggle="modal" data-bs-target="#detailsModal"
                                                data-unite-id="${u.id}"
                                                data-unite-numero="${u.numeroUnite}"
                                                data-unite-pieces="${u.nombrePiece}"
                                                data-unite-superficie="${u.superficie}"
                                                data-unite-loyer="${u.loyerMensuel}"
                                                data-unite-image="${u.image}"
                                                data-immeuble-nom="${u.immeuble.nom}"
                                                data-immeuble-adresse="${u.immeuble.adresse}"
                                                data-immeuble-equipements="${u.immeuble.equipements}"
                                                data-immeuble-description="${u.immeuble.description}">
                                            <i class="fas fa-eye me-1"></i>Voir détails
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <!-- Message si aucune unité -->
                <div class="col-12">
                    <div class="text-center py-5">
                        <div class="mb-4">
                            <i class="fas fa-search" style="font-size: 5rem; opacity: 0.3; color: #6c757d;"></i>
                        </div>
                        <h4 class="text-muted">Aucun logement trouvé</h4>
                        <p class="text-muted">
                            <c:choose>
                                <c:when test="${not empty param.searchNumero}">
                                    Aucun résultat pour "${param.searchNumero}". Essayez avec d'autres critères.
                                </c:when>
                                <c:otherwise>
                                    Aucun logement n'est disponible pour le moment.
                                </c:otherwise>
                            </c:choose>
                        </p>
                        <a href="unite" class="btn btn-primary">
                            <i class="fas fa-refresh me-1"></i>Voir tous les logements
                        </a>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<!-- Modal détails de l'unité -->
<div class="modal fade" id="detailsModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="fas fa-info-circle me-2"></i>Détails du logement
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="row">
                    <div class="col-md-6">
                        <!-- Image dans le modal -->
                        <div id="modalImageContainer">
                            <!-- Contenu généré dynamiquement par JavaScript -->
                        </div>
                    </div>
                    <div class="col-md-6">
                        <h4 id="modalImmeuble"></h4>
                        <p class="text-muted">
                            <i class="fas fa-map-marker-alt me-1"></i>
                            <span id="modalAdresse"></span>
                        </p>

                        <div class="features-grid mb-4">
                            <div class="feature-box">
                                <i class="fas fa-door-open text-primary mb-2"></i><br>
                                <strong id="modalPieces"></strong><br>
                                <small>Pièces</small>
                            </div>
                            <div class="feature-box">
                                <i class="fas fa-expand-arrows-alt text-info mb-2"></i><br>
                                <strong id="modalSuperficie"></strong><br>
                                <small>m²</small>
                            </div>
                            <div class="feature-box">
                                <i class="fas fa-money-bill text-success mb-2"></i><br>
                                <strong id="modalLoyer"></strong><br>
                                <small>FCFA/mois</small>
                            </div>
                        </div>

                        <div class="mb-3">
                            <h6><i class="fas fa-tools me-1"></i>Équipements :</h6>
                            <p id="modalEquipements" class="text-muted"></p>
                        </div>

                        <div class="mb-3">
                            <h6><i class="fas fa-info-circle me-1"></i>Description :</h6>
                            <p id="modalDescription" class="text-muted"></p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="fas fa-times me-1"></i>Fermer
                </button>

                <!-- Formulaire de réservation dans le modal -->
                <form method="POST" action="demandeLocation" style="display: inline; margin: 0;">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" id="modalUniteId" name="uniteId" value="">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-bookmark me-1"></i>Réserver ce logement
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Modal détails
    const detailsModal = document.getElementById('detailsModal');
    if (detailsModal) {
        detailsModal.addEventListener('show.bs.modal', function(event) {
            const button = event.relatedTarget;

            // Récupérer les données
            const uniteId = button.getAttribute('data-unite-id');
            const numero = button.getAttribute('data-unite-numero');
            const pieces = button.getAttribute('data-unite-pieces');
            const superficie = button.getAttribute('data-unite-superficie');
            const loyer = button.getAttribute('data-unite-loyer');
            const image = button.getAttribute('data-unite-image');
            const immeubleNom = button.getAttribute('data-immeuble-nom');
            const immeubleAdresse = button.getAttribute('data-immeuble-adresse');
            const equipements = button.getAttribute('data-immeuble-equipements');
            const description = button.getAttribute('data-immeuble-description');

            // Remplir le modal
            document.getElementById('modalImmeuble').textContent = immeubleNom;
            document.getElementById('modalAdresse').textContent = immeubleAdresse;
            document.getElementById('modalPieces').textContent = pieces;
            document.getElementById('modalSuperficie').textContent = superficie;
            document.getElementById('modalLoyer').textContent = new Intl.NumberFormat('fr-FR').format(loyer);
            document.getElementById('modalEquipements').textContent = equipements || 'Non spécifié';
            document.getElementById('modalDescription').textContent = description || 'Aucune description disponible';
            document.getElementById('modalUniteId').value = uniteId;

            // Gestion de l'image dans le modal
            const imageContainer = document.getElementById('modalImageContainer');
            if (image && image.trim() !== '' && image !== 'null') {
                imageContainer.innerHTML = `
                    <img src="images/unites/${image}"
                         class="modal-image"
                         alt="Unité ${numero}">
                `;
            } else {
                imageContainer.innerHTML = `
                    <div class="no-image-placeholder" style="height: 250px; border-radius: 10px;">
                        <div>
                            <i class="fas fa-home" style="font-size: 4rem; opacity: 0.7;"></i>
                            <p class="mb-0 mt-2">Unité N° ${numero}</p>
                        </div>
                    </div>
                `;
            }
        });
    }
</script>

</body>
</html>