<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Paiements</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .payment-method-card {
            transition: all 0.3s ease;
            cursor: pointer;
            border: 2px solid transparent;
        }
        .payment-method-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }
        .payment-method-card.selected {
            border-color: #0d6efd;
            background-color: #f8f9ff;
        }
        .contract-card {
            border-left: 4px solid #0d6efd;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .contract-card:hover {
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .amount-input {
            font-size: 1.2rem;
            font-weight: bold;
        }
        .btn-pay {
            background: linear-gradient(45deg, #28a745, #20c997);
            border: none;
            color: white;
            font-weight: bold;
            padding: 12px 30px;
            border-radius: 50px;
            transition: all 0.3s ease;
        }
        .btn-pay:hover {
            background: linear-gradient(45deg, #218838, #1ba085);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40,167,69,0.4);
            color: white;
        }
        .payment-form {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px;
        }
        .form-control:focus {
            border-color: #80bdff;
            box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25);
        }
        .status-indicator {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            display: inline-block;
            margin-right: 8px;
        }
        .status-pending { background-color: #ffc107; }
        .status-paid { background-color: #28a745; }
        .status-overdue { background-color: #dc3545; }
        .status-partial { background-color: #17a2b8; }
    </style>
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
                        <i class="fas fa-credit-card me-2 text-primary"></i>
                        Gestion des Paiements
                    </h2>
                    <p class="text-muted">
                        Effectuez vos paiements de loyer en toute sécurité
                    </p>
                </div>
                <div class="text-end">
                    <span class="badge bg-info fs-6">
                        ${not empty contrats ? contrats.size() : 0} contrat(s) actif(s)
                    </span>
                </div>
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

    <div class="row">
        <!-- Liste des contrats à payer -->
        <div class="col-lg-8">
            <div class="card shadow-sm mb-4">
                <div class="card-header bg-white">
                    <h5 class="mb-0">
                        <i class="fas fa-file-contract me-2"></i>
                        Mes Contrats de Location
                    </h5>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${not empty contrats}">
                            <c:forEach var="contrat" items="${contrats}" varStatus="status">
                                <div class="contract-card card mb-3" data-contrat-id="${contrat.id}">
                                    <div class="card-body">
                                        <div class="row align-items-center">
                                            <div class="col-md-2">
                                                <div class="text-center">
                                                    <span class="badge bg-secondary fs-6">#${contrat.id}</span>
                                                </div>
                                            </div>
                                            <div class="col-md-4">
                                                <h6 class="mb-1">
                                                    <c:choose>
                                                        <c:when test="${not empty contrat.unite && not empty contrat.unite.immeuble}">
                                                            ${contrat.unite.immeuble.nom}
                                                        </c:when>
                                                        <c:otherwise>Immeuble non défini</c:otherwise>
                                                    </c:choose>
                                                </h6>
                                                <small class="text-muted">
                                                    <c:choose>
                                                        <c:when test="${not empty contrat.unite}">
                                                            Unité N° ${contrat.unite.numeroUnite} - ${contrat.unite.nombrePiece} pièces
                                                        </c:when>
                                                        <c:otherwise>Unité non définie</c:otherwise>
                                                    </c:choose>
                                                </small>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="text-center">
                                                    <h5 class="text-primary mb-0">
                                                        <c:choose>
                                                            <c:when test="${not empty contrat.unite && not empty contrat.unite.loyerMensuel}">
                                                                <fmt:formatNumber value="${contrat.unite.loyerMensuel}"
                                                                                  type="number" groupingUsed="true" /> FCFA
                                                            </c:when>
                                                            <c:otherwise>Montant non défini</c:otherwise>
                                                        </c:choose>
                                                    </h5>
                                                    <small class="text-muted">Loyer mensuel</small>
                                                </div>
                                            </div>
                                            <div class="col-md-2">
                                                <c:choose>
                                                    <c:when test="${contrat.statut == 'ACTIF'}">
                                                        <span class="status-indicator status-pending"></span>En attente
                                                    </c:when>
                                                    <c:when test="${contrat.statut == 'EXPIRE'}">
                                                        <span class="status-indicator status-overdue"></span>Expiré
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="status-indicator status-paid"></span>${contrat.statut}
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div class="col-md-1">
                                                <button class="btn btn-primary btn-sm select-contract"
                                                        data-contrat-id="${contrat.id}"
                                                        data-montant="${not empty contrat.unite && not empty contrat.unite.loyerMensuel ? contrat.unite.loyerMensuel : 0}"
                                                        data-immeuble="${not empty contrat.unite && not empty contrat.unite.immeuble ? contrat.unite.immeuble.nom : 'Non défini'}"
                                                        data-unite="${not empty contrat.unite ? contrat.unite.numeroUnite : 'N/A'}">
                                                    <i class="fas fa-hand-pointer"></i>
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-5">
                                <i class="fas fa-file-contract fa-4x text-muted mb-3"></i>
                                <h4 class="text-muted">Aucun contrat actif</h4>
                                <p class="text-muted">Vous n'avez pas de contrat de location actif.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <!-- Formulaire de paiement -->
        <div class="col-lg-4">
            <div class="payment-form card shadow-lg">
                <div class="card-header bg-transparent border-0 text-white">
                    <h5 class="mb-0">
                        <i class="fas fa-payment me-2"></i>
                        Effectuer un Paiement
                    </h5>
                </div>
                <div class="card-body">
                    <form id="paymentForm" action="paiements" method="post">
                        <input type="hidden" id="selectedContratId" name="contratId" value="">

                        <!-- Montant -->
                        <div class="mb-4">
                            <label for="montant" class="form-label text-white">Montant à payer</label>
                            <div class="input-group">
                                <input type="text" class="form-control amount-input" id="montant"
                                       placeholder="Sélectionnez un contrat" readonly>
                                <span class="input-group-text">FCFA</span>
                            </div>
                            <input type="hidden" id="montantRaw" name="montant" value="">
                        </div>

                        <!-- Méthodes de paiement -->
                        <div class="mb-4">
                            <label class="form-label text-white">Choisir une méthode de paiement</label>
                            <div class="row g-2">
                                <!-- Orange Money -->
                                <div class="col-6">
                                    <div class="payment-method-card card h-100 text-center p-2"
                                         data-method="orange_money">
                                        <div class="card-body p-2">
                                            <div class="text-warning mb-2">
                                                <i class="fas fa-mobile-alt fa-2x"></i>
                                            </div>
                                            <h6 class="card-title mb-0" style="font-size: 0.9rem;">Orange Money</h6>
                                        </div>
                                    </div>
                                </div>

                                <!-- Wave -->
                                <div class="col-6">
                                    <div class="payment-method-card card h-100 text-center p-2"
                                         data-method="wave">
                                        <div class="card-body p-2">
                                            <div class="text-primary mb-2">
                                                <i class="fas fa-water fa-2x"></i>
                                            </div>
                                            <h6 class="card-title mb-0" style="font-size: 0.9rem;">Wave</h6>
                                        </div>
                                    </div>
                                </div>

                                <!-- Free Money -->
                                <div class="col-6">
                                    <div class="payment-method-card card h-100 text-center p-2"
                                         data-method="free_money">
                                        <div class="card-body p-2">
                                            <div class="text-info mb-2">
                                                <i class="fas fa-mobile fa-2x"></i>
                                            </div>
                                            <h6 class="card-title mb-0" style="font-size: 0.9rem;">Free Money</h6>
                                        </div>
                                    </div>
                                </div>

                                <!-- Carte Bancaire -->
                                <div class="col-6">
                                    <div class="payment-method-card card h-100 text-center p-2"
                                         data-method="carte_bancaire">
                                        <div class="card-body p-2">
                                            <div class="text-success mb-2">
                                                <i class="fas fa-credit-card fa-2x"></i>
                                            </div>
                                            <h6 class="card-title mb-0" style="font-size: 0.9rem;">Carte Bancaire</h6>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <input type="hidden" id="paymentMethod" name="paymentMethod" value="">

                        <!-- Champs spécifiques selon la méthode -->

                        <!-- Orange Money / Wave / Free Money -->
                        <div id="mobileMoneyFields" class="mb-3" style="display: none;">
                            <label for="telephone" class="form-label text-white">Numéro de téléphone</label>
                            <input type="tel" class="form-control" id="telephone" name="telephone"
                                   placeholder="77 123 45 67">
                        </div>

                        <!-- Carte Bancaire -->
                        <div id="cardFields" style="display: none;">
                            <div class="mb-3">
                                <label for="cardNumber" class="form-label text-white">Numéro de carte</label>
                                <input type="text" class="form-control" id="cardNumber" name="cardNumber"
                                       placeholder="1234 5678 9012 3456" maxlength="19">
                            </div>
                            <div class="row">
                                <div class="col-8">
                                    <label for="expiryDate" class="form-label text-white">Date d'expiration</label>
                                    <input type="text" class="form-control" id="expiryDate" name="expiryDate"
                                           placeholder="MM/AA" maxlength="5">
                                </div>
                                <div class="col-4">
                                    <label for="cvv" class="form-label text-white">CVV</label>
                                    <input type="text" class="form-control" id="cvv" name="cvv"
                                           placeholder="123" maxlength="3">
                                </div>
                            </div>
                        </div>

                        <!-- Bouton de paiement -->
                        <div class="d-grid mt-4">
                            <button type="submit" class="btn btn-pay" id="payButton" disabled>
                                <i class="fas fa-lock me-2"></i>
                                Payer Maintenant
                            </button>
                        </div>

                        <!-- Information sécurité -->
                        <div class="mt-3 text-center">
                            <small class="text-white-50">
                                <i class="fas fa-shield-alt me-1"></i>
                                Paiement sécurisé SSL 256-bit
                            </small>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Historique récent -->
            <div class="card shadow-sm mt-4">
                <div class="card-header">
                    <h6 class="mb-0">
                        <i class="fas fa-history me-2"></i>
                        Derniers Paiements
                    </h6>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${not empty historiquesPaiements}">
                            <c:forEach var="paiement" items="${historiquesPaiements}" varStatus="status">
                                <div class="d-flex justify-content-between align-items-center mb-2">
                                    <div>
                                        <small class="text-muted">${paiement.datePaiement}</small>
                                        <br>
                                        <strong>Contrat #${paiement.contrat.id}</strong>
                                    </div>
                                    <div class="text-end">
                                        <div class="text-success fw-bold">
                                            <fmt:formatNumber value="${paiement.montant}"
                                                              type="number" groupingUsed="true" /> FCFA
                                        </div>
                                        <small class="text-muted">${paiement.methodePaiement}</small>
                                    </div>
                                </div>
                                <c:if test="${!status.last}"><hr class="my-2"></c:if>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center text-muted">
                                <i class="fas fa-receipt fa-2x mb-2"></i>
                                <p class="mb-0">Aucun paiement effectué</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Modal de confirmation -->
<div class="modal fade" id="confirmationModal" tabindex="-1" aria-labelledby="confirmationModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header bg-success text-white">
                <h5 class="modal-title" id="confirmationModalLabel">
                    <i class="fas fa-check-circle me-2"></i>
                    Paiement en cours...
                </h5>
            </div>
            <div class="modal-body text-center">
                <div class="spinner-border text-success mb-3" role="status">
                    <span class="visually-hidden">Traitement...</span>
                </div>
                <h5>Traitement de votre paiement</h5>
                <p class="text-muted">Veuillez patienter pendant que nous traitons votre transaction.</p>
                <div id="paymentSummary"></div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const contractCards = document.querySelectorAll('.select-contract');
        const paymentMethods = document.querySelectorAll('.payment-method-card');
        const paymentForm = document.getElementById('paymentForm');
        const payButton = document.getElementById('payButton');

        // Sélection du contrat
        contractCards.forEach(card => {
            card.addEventListener('click', function() {
                const contratId = this.getAttribute('data-contrat-id');
                const montant = parseFloat(this.getAttribute('data-montant'));

                console.log('Contrat sélectionné:', contratId, 'Montant:', montant);

                // Mettre à jour le formulaire
                document.getElementById('selectedContratId').value = contratId;

                // Formater et afficher le montant
                if (montant && montant > 0) {
                    const montantFormate = new Intl.NumberFormat('fr-FR').format(montant);
                    document.getElementById('montant').value = montantFormate;
                    document.getElementById('montantRaw').value = montant;

                    // Changer le placeholder pour confirmer la sélection
                    document.getElementById('montant').placeholder = montantFormate + ' FCFA';
                } else {
                    document.getElementById('montant').value = '0';
                    document.getElementById('montantRaw').value = '0';
                    document.getElementById('montant').placeholder = 'Montant non défini';
                }

                // Marquer le contrat comme sélectionné visuellement
                document.querySelectorAll('.contract-card').forEach(c => {
                    c.classList.remove('border-primary');
                    c.style.backgroundColor = '';
                });

                this.closest('.contract-card').classList.add('border-primary');
                this.closest('.contract-card').style.backgroundColor = '#f8f9ff';

                // Afficher un feedback visuel sur le champ montant
                const montantField = document.getElementById('montant');
                montantField.style.backgroundColor = '#d4edda';
                montantField.style.border = '2px solid #28a745';

                setTimeout(() => {
                    montantField.style.backgroundColor = '';
                    montantField.style.border = '';
                }, 1500);

                checkFormValidity();
            });
        });

        // Sélection de la méthode de paiement
        paymentMethods.forEach(method => {
            method.addEventListener('click', function() {
                // Retirer la sélection précédente
                paymentMethods.forEach(m => m.classList.remove('selected'));

                // Ajouter la sélection à la méthode cliquée
                this.classList.add('selected');

                const methodType = this.getAttribute('data-method');
                document.getElementById('paymentMethod').value = methodType;

                // Afficher/masquer les champs selon la méthode
                const mobileFields = document.getElementById('mobileMoneyFields');
                const cardFields = document.getElementById('cardFields');

                if (methodType === 'carte_bancaire') {
                    mobileFields.style.display = 'none';
                    cardFields.style.display = 'block';
                    // Rendre les champs carte requis
                    document.getElementById('cardNumber').required = true;
                    document.getElementById('expiryDate').required = true;
                    document.getElementById('cvv').required = true;
                    document.getElementById('telephone').required = false;
                } else {
                    mobileFields.style.display = 'block';
                    cardFields.style.display = 'none';
                    // Rendre le téléphone requis
                    document.getElementById('telephone').required = true;
                    document.getElementById('cardNumber').required = false;
                    document.getElementById('expiryDate').required = false;
                    document.getElementById('cvv').required = false;
                }

                checkFormValidity();
            });
        });

        // Formatage des champs carte
        document.getElementById('cardNumber').addEventListener('input', function(e) {
            let x = e.target.value.replace(/\s+/g, '').replace(/[^0-9]/gi, '');
            let formattedInputValue = x.match(/.{1,4}/g)?.join(' ') || x;
            e.target.value = formattedInputValue;
        });

        document.getElementById('expiryDate').addEventListener('input', function(e) {
            let x = e.target.value.replace(/\D/g, '');
            if (x.length >= 2) {
                x = x.substring(0, 2) + '/' + x.substring(2, 4);
            }
            e.target.value = x;
        });

        document.getElementById('cvv').addEventListener('input', function(e) {
            e.target.value = e.target.value.replace(/\D/g, '');
        });

        // Formatage du téléphone
        document.getElementById('telephone').addEventListener('input', function(e) {
            let x = e.target.value.replace(/\D/g, '');
            if (x.length >= 2) {
                x = x.substring(0, 2) + ' ' + x.substring(2, 5) + ' ' + x.substring(5, 7) + ' ' + x.substring(7, 9);
            }
            e.target.value = x.trim();
        });

        // Vérifier la validité du formulaire
        function checkFormValidity() {
            const contratSelected = document.getElementById('selectedContratId').value !== '';
            const methodSelected = document.getElementById('paymentMethod').value !== '';

            let fieldsValid = false;
            const method = document.getElementById('paymentMethod').value;

            if (method === 'carte_bancaire') {
                const cardNumber = document.getElementById('cardNumber').value.replace(/\s/g, '');
                const expiryDate = document.getElementById('expiryDate').value;
                const cvv = document.getElementById('cvv').value;
                fieldsValid = cardNumber.length >= 16 && expiryDate.length === 5 && cvv.length >= 3;
            } else if (method && method !== '') {
                const telephone = document.getElementById('telephone').value.replace(/\s/g, '');
                fieldsValid = telephone.length >= 9;
            }

            payButton.disabled = !(contratSelected && methodSelected && fieldsValid);
        }

        // Écouter les changements dans les champs
        document.querySelectorAll('input').forEach(input => {
            input.addEventListener('input', checkFormValidity);
        });

        // Soumission du formulaire
        paymentForm.addEventListener('submit', function(e) {
            e.preventDefault();

            // Afficher le modal de confirmation
            const modal = new bootstrap.Modal(document.getElementById('confirmationModal'));

            // Préparer le résumé
            const contratId = document.getElementById('selectedContratId').value;
            const montantDisplay = document.getElementById('montant').value;
            const montantRaw = document.getElementById('montantRaw').value;
            const method = document.getElementById('paymentMethod').value;

            // Mettre le montant brut dans le champ caché pour envoi
            document.getElementById('montantRaw').value = montantRaw;

            document.getElementById('paymentSummary').innerHTML = `
            <div class="mt-3 p-3 bg-light rounded">
                <strong>Contrat:</strong> #${contratId}<br>
                <strong>Montant:</strong> ${montantDisplay} FCFA<br>
                <strong>Méthode:</strong> ${method.replace('_', ' ').toUpperCase()}
            </div>
        `;

            modal.show();

            // Simuler le traitement (remplacer par la vraie soumission)
            setTimeout(() => {
                modal.hide();
                this.submit(); // Soumettre le formulaire
            }, 3000);
        });

        // Auto-masquage des alertes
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