<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8" />
    <title>Gestion Immobilière</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <script src="https://cdn.tailwindcss.com"></script>
</head>
<!-- Navbar -->
<nav class="bg-white shadow-lg border-b border-gray-200">
    <div class="max-w-7xl mx-auto px-4">
        <div class="flex justify-between items-center h-16">
            <!-- Logo -->
            <div class="flex items-center">
                <a href="${pageContext.request.contextPath}/" class="text-2xl font-bold text-blue-600">
                    🏢 Gestion Immobilière
                </a>
            </div>

            <!-- Navigation Links -->
            <div class="hidden md:flex items-center space-x-8">
                <!-- Lien Accueil - Visible pour tous -->
                <!-- <a href="${pageContext.request.contextPath}/dashboard/index.jsp"
                   class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                    Accueil
                </a>-->

                <!-- Links pour ADMIN uniquement -->
                <c:if test="${sessionScope.user.role == 'ADMIN'}">
                    <a href="${pageContext.request.contextPath}/dashboard/admin_jstl"
                       class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                        Accueil
                    </a>
                    <a href="${pageContext.request.contextPath}/user"
                       class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                        Utilisateurs
                    </a>
                    <a href="${pageContext.request.contextPath}/immeuble"
                       class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                        Immeubles
                    </a>
                    <a href="${pageContext.request.contextPath}/unite"
                       class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                        Unités de Location
                    </a>
                    <a href="${pageContext.request.contextPath}/rapports"
                       class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                        Rapports
                    </a>
                </c:if>

                <!-- Links pour PROPRIETAIRE uniquement -->
                <c:if test="${sessionScope.user.role == 'PROPRIETAIRE'}">
                    <a href="${pageContext.request.contextPath}/dashboard/proprietaireIndex"
                       class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                        Accueil
                    </a>
                    <a href="${pageContext.request.contextPath}/immeuble"
                       class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                        Mes Immeubles
                    </a>
                    <a href="${pageContext.request.contextPath}/unite"
                       class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                        Mes Unités
                    </a>
                    <a href="${pageContext.request.contextPath}/contrats"
                       class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                        Mes Locations
                    </a>
                    <a href="${pageContext.request.contextPath}/demandeLocation"
                       class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                        Demandes
                        <c:if test="${not empty demandesEnAttente && demandesEnAttente > 0}">
                            <span class="bg-red-500 text-white text-xs font-bold px-2 py-1 rounded-full ml-1">${demandesEnAttente}</span>
                        </c:if>
                    </a>

                </c:if>

                <!-- Links pour LOCATAIRE uniquement -->
                <c:if test="${sessionScope.user.role == 'LOCATAIRE'}">
                    <a href="${pageContext.request.contextPath}/locataireIndex"
                       class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                        Accueil
                    </a>

                    <a href="${pageContext.request.contextPath}/demandeLocation"
                       class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                        Mes Demandes
                    </a>
                    <a href="${pageContext.request.contextPath}/contrats"
                       class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                        Mes Contrats
                    </a>
                    <a href="${pageContext.request.contextPath}/paiements"
                       class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium transition-colors">
                        Paiements
                    </a>

                </c:if>
            </div>

            <!-- User Menu -->
            <div class="flex items-center space-x-4">
                <!-- Notifications -->
                <c:if test="${not empty sessionScope.user}">
                    <div class="relative">
                        <button id="notifications-button" class="text-gray-700 hover:text-blue-600 focus:outline-none">

                            <c:if test="${not empty nombreNotifications && nombreNotifications > 0}">
                                <span class="absolute -top-2 -right-2 bg-red-500 text-white text-xs font-bold px-2 py-1 rounded-full">${nombreNotifications}</span>
                            </c:if>
                        </button>
                    </div>
                </c:if>

                <!-- User Dropdown -->
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <div class="relative">
                            <button id="user-menu-button" class="flex items-center text-gray-700 hover:text-blue-600 focus:outline-none">
                                <div class="flex items-center space-x-2">
                                    <div class="w-8 h-8 bg-blue-600 rounded-full flex items-center justify-center text-white font-semibold text-sm">
                                            ${sessionScope.user.prenom.charAt(0)}${sessionScope.user.nom.charAt(0)}
                                    </div>
                                    <span class="text-sm font-medium">${sessionScope.user.prenom} ${sessionScope.user.nom}</span>
                                    <span class="text-xs px-2 py-1 rounded-full
                                        ${sessionScope.user.role == 'ADMIN' ? 'bg-red-100 text-red-800' :
                                          sessionScope.user.role == 'PROPRIETAIRE' ? 'bg-green-100 text-green-800' :
                                          'bg-blue-100 text-blue-800'}">
                                            ${sessionScope.user.role}
                                    </span>
                                </div>
                                <svg class="ml-2 h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"></path>
                                </svg>
                            </button>

                            <!-- Dropdown Menu -->
                            <div id="user-dropdown" class="hidden absolute right-0 mt-2 w-48 bg-white rounded-md shadow-lg py-1 z-50">
                                <a href="${pageContext.request.contextPath}/profil"
                                   class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-100">
                                    Mon Profil
                                </a>
                                <c:if test="${sessionScope.user.role == 'ADMIN'}">
                                    <a href="${pageContext.request.contextPath}/configuration"
                                       class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-100">
                                        Configuration
                                    </a>
                                </c:if>
                                <div class="border-t border-gray-100"></div>
                                <a href="${pageContext.request.contextPath}/auth"
                                   class="block px-4 py-2 text-sm text-red-600 hover:bg-red-50">
                                    Déconnexion
                                </a>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <!-- Boutons Connexion/Inscription -->
                        <div class="flex items-center space-x-4">
                            <a href="${pageContext.request.contextPath}/login"
                               class="text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-sm font-medium">
                                Connexion
                            </a>
                            <a href="${pageContext.request.contextPath}/register"
                               class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-md text-sm font-medium">
                                S'inscrire
                            </a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Mobile menu button -->
            <div class="md:hidden">
                <button id="mobile-menu-button" class="text-gray-700 hover:text-blue-600 focus:outline-none focus:text-blue-600">
                    <svg class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
                    </svg>
                </button>
            </div>
        </div>

        <!-- Mobile menu -->
        <div id="mobile-menu" class="md:hidden hidden">
            <div class="px-2 pt-2 pb-3 space-y-1 bg-gray-50">
                <!-- Accueil - Visible pour tous -->
                <a href="${pageContext.request.contextPath}/"
                   class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                    Accueil
                </a>

                <!-- Mobile links pour ADMIN -->
                <c:if test="${sessionScope.user.role == 'ADMIN'}">
                    <a href="${pageContext.request.contextPath}/user"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Utilisateurs
                    </a>
                    <a href="${pageContext.request.contextPath}/immeuble"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Immeubles
                    </a>
                    <a href="${pageContext.request.contextPath}/unite"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Unités de Location
                    </a>
                    <a href="${pageContext.request.contextPath}/contrats"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Contrats
                    </a>
                    <a href="${pageContext.request.contextPath}/paiements"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Paiements
                    </a>
                    <a href="${pageContext.request.contextPath}/rapports"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Rapports
                    </a>
                </c:if>

                <!-- Mobile links pour PROPRIETAIRE -->
                <c:if test="${sessionScope.user.role == 'PROPRIETAIRE'}">
                    <a href="${pageContext.request.contextPath}/mes-immeubles"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Mes Immeubles
                    </a>
                    <a href="${pageContext.request.contextPath}/mes-unites"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Mes Unités
                    </a>
                    <a href="${pageContext.request.contextPath}/mes-locations"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Mes Locations
                    </a>
                    <a href="${pageContext.request.contextPath}/demandes-location"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Demandes
                    </a>
                    <a href="${pageContext.request.contextPath}/mes-revenus"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Revenus
                    </a>
                </c:if>

                <!-- Mobile links pour LOCATAIRE -->
                <c:if test="${sessionScope.user.role == 'LOCATAIRE'}">
                    <a href="${pageContext.request.contextPath}/recherche-logement"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Rechercher
                    </a>
                    <a href="${pageContext.request.contextPath}/mes-favoris"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Favoris
                    </a>
                    <a href="${pageContext.request.contextPath}/mes-demandes"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Mes Demandes
                    </a>
                    <a href="${pageContext.request.contextPath}/mes-contrats"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Mes Contrats
                    </a>
                    <a href="${pageContext.request.contextPath}/mes-paiements"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Paiements
                    </a>
                    <a href="${pageContext.request.contextPath}/mes-reçus"
                       class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                        Reçus
                    </a>
                </c:if>

                <!-- Mobile User Actions -->
                <c:if test="${not empty sessionScope.user}">
                    <div class="border-t border-gray-200 pt-4">
                        <div class="flex items-center px-3 py-2">
                            <div class="w-8 h-8 bg-blue-600 rounded-full flex items-center justify-center text-white font-semibold text-sm mr-3">
                                    ${sessionScope.user.prenom.charAt(0)}${sessionScope.user.nom.charAt(0)}
                            </div>
                            <div>
                                <p class="text-base font-medium text-gray-800">${sessionScope.user.prenom} ${sessionScope.user.nom}</p>
                                <p class="text-sm text-gray-500">${sessionScope.user.role}</p>
                            </div>
                        </div>
                        <a href="${pageContext.request.contextPath}/profil"
                           class="block text-gray-700 hover:text-blue-600 px-3 py-2 rounded-md text-base font-medium">
                            Mon Profil
                        </a>
                        <a href="${pageContext.request.contextPath}/logout"
                           class="block text-red-600 hover:text-red-800 px-3 py-2 rounded-md text-base font-medium">
                            Déconnexion
                        </a>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</nav>

<script>
    // Mobile menu toggle
    document.getElementById('mobile-menu-button')?.addEventListener('click', function() {
        const mobileMenu = document.getElementById('mobile-menu');
        mobileMenu.classList.toggle('hidden');
    });

    // User dropdown toggle
    document.getElementById('user-menu-button')?.addEventListener('click', function(e) {
        e.preventDefault();
        const dropdown = document.getElementById('user-dropdown');
        dropdown.classList.toggle('hidden');
    });

    // Close dropdown when clicking outside
    document.addEventListener('click', function(event) {
        const userButton = document.getElementById('user-menu-button');
        const dropdown = document.getElementById('user-dropdown');

        if (userButton && dropdown && !userButton.contains(event.target) && !dropdown.contains(event.target)) {
            dropdown.classList.add('hidden');
        }
    });

    // Notifications dropdown (placeholder)
    document.getElementById('notifications-button')?.addEventListener('click', function() {
        // Implémenter la logique des notifications
        alert('Fonctionnalité des notifications à implémenter');
    });
</script>