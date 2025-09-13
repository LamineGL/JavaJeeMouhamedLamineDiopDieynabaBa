<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des Unités de Location</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .unit-image {
            width: 80px;
            height: 60px;
            object-fit: cover;
            border-radius: 5px;
            border: 2px solid #dee2e6;
        }
        .no-image {
            width: 80px;
            height: 60px;
            background-color: #f8f9fa;
            border: 2px dashed #dee2e6;
            border-radius: 5px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            color: #6c757d;
        }
        .image-cell {
            text-align: center;
            vertical-align: middle;
        }
        .search-form {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body class="bg-gradient-to-br from-blue-50 to-white font-sans min-h-screen">

<%@include file="../../navbar/navbar.jsp"%>

<div class="container mt-4">
    <div class="row">
        <div class="col-12">
            <h2 class="mb-4">
                <i class="fas fa-building"></i> Liste des Unités de Location
            </h2>

            <!-- Formulaire de recherche -->
            <div class="search-form">
                <form method="get" action="unite" class="row g-3">
                    <input type="hidden" name="action" value="list">
                    <div class="col-md-6">
                        <label for="searchNumero" class="form-label">Rechercher par numéro d'unité :</label>
                        <input type="text"
                               class="form-control"
                               id="searchNumero"
                               name="searchNumero"
                               value="${param.searchNumero}"
                               placeholder="Entrez le numéro d'unité...">
                    </div>
                    <div class="col-md-6 d-flex align-items-end">
                        <button type="submit" class="btn btn-outline-primary me-2">
                            <i class="fas fa-search"></i> Rechercher
                        </button>
                        <a href="unite" class="btn btn-outline-secondary">
                            <i class="fas fa-refresh"></i> Réinitialiser
                        </a>
                    </div>
                </form>
            </div>

            <!-- Bouton d'ajout -->
            <div class="mb-3">
                <a href="unite?action=add" class="btn btn-primary">
                    <i class="fas fa-plus"></i> Ajouter une unité
                </a>
            </div>

            <!-- Message si aucune unité trouvée -->
            <c:if test="${empty unite}">
                <div class="alert alert-info" role="alert">
                    <i class="fas fa-info-circle"></i> Aucune unité de location trouvée.
                </div>
            </c:if>

            <!-- Tableau des unités -->
            <c:if test="${not empty unite}">
                <div class="card">
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-hover table-striped">
                                <thead class="table-dark">
                                <tr>
                                    <th scope="col">ID</th>
                                    <th scope="col">Image</th>
                                    <th scope="col">Numéro</th>
                                    <th scope="col">Pièces</th>
                                    <th scope="col">Superficie</th>
                                    <th scope="col">Loyer Mensuel</th>
                                    <th scope="col">Immeuble</th>
                                    <th scope="col">Actions</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="u" items="${unite}">
                                    <tr>
                                        <td class="fw-bold">${u.id}</td>

                                        <!-- Colonne Image -->
                                        <td class="image-cell">
                                            <c:choose>
                                                <c:when test="${not empty u.image}">
                                                    <img src="images/unites/${u.image}"
                                                         alt="Unité ${u.numeroUnite}"
                                                         class="unit-image"
                                                         data-bs-toggle="modal"
                                                         data-bs-target="#imageModal${u.id}"
                                                         style="cursor: pointer;"
                                                         title="Cliquez pour agrandir">

                                                    <!-- Modal pour afficher l'image en grand -->
                                                    <div class="modal fade" id="imageModal${u.id}" tabindex="-1">
                                                        <div class="modal-dialog modal-lg">
                                                            <div class="modal-content">
                                                                <div class="modal-header">
                                                                    <h5 class="modal-title">Unité ${u.numeroUnite} - ${u.immeuble.nom}</h5>
                                                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                                                </div>
                                                                <div class="modal-body text-center">
                                                                    <img src="images/unites/${u.image}"
                                                                         alt="Unité ${u.numeroUnite}"
                                                                         class="img-fluid rounded">
                                                                    <div class="mt-3">
                                                                        <p><strong>Superficie:</strong> ${u.superficie} m²</p>
                                                                        <p><strong>Nombre de pièces:</strong> ${u.nombrePiece}</p>
                                                                        <p><strong>Loyer:</strong> ${u.loyerMensuel} FCFA</p>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="no-image">
                                                        <span>Aucune<br>image</span>
                                                    </div>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td class="fw-bold text-primary">${u.numeroUnite}</td>
                                        <td>
                                            <span class="badge bg-secondary">${u.nombrePiece} pièces</span>
                                        </td>
                                        <td>${u.superficie} m²</td>
                                        <td class="fw-bold text-success">
                                            <fmt:formatNumber value="${u.loyerMensuel}" pattern="#,##0" /> FCFA
                                        </td>
                                        <td>
                                            <span class="badge bg-info text-dark">${u.immeuble.nom}</span>
                                        </td>
                                        <td>
                                            <div class="btn-group" role="group">
                                                <a href="unite?action=edit&id=${u.id}"
                                                   class="btn btn-warning btn-sm"
                                                   title="Modifier">
                                                    <i class="fas fa-edit"></i>
                                                </a>
                                                <a href="unite?action=delete&id=${u.id}"
                                                   class="btn btn-danger btn-sm"
                                                   title="Supprimer"
                                                   onclick="return confirm('Êtes-vous sûr de vouloir supprimer cette unité ?')">
                                                    <i class="fas fa-trash"></i>
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </c:if>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<!-- Font Awesome pour les icônes -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/js/all.min.js"></script>

</body>
</html>