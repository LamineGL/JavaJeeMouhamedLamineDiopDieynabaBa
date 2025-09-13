<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<body class="bg-gradient-to-br from-blue-50 to-white font-sans min-h-screen">
<%@include file="../../navbar/navbar.jsp"%>

<h2>Liste des Utilisateurs</h2>

<!-- Barre de recherche -->
<form method="get" action="user" class="mb-3">
    <input type="text" name="searchNom" placeholder="Rechercher par nom" class="form-control w-25 d-inline"/>
    <button type="submit" class="btn btn-primary btn-sm">Rechercher</button>
    <a href="user?action=add" class="btn btn-success btn-sm">Ajouter</a>
</form>

<!-- Table utilisateurs -->
<table class="table table-bordered table-striped">
    <thead>
    <tr>
        <th>ID</th>
        <th>Nom</th>
        <th>Prénom</th>
        <th>Email</th>
        <th>Rôle</th>
        <th>Téléphone</th>
        <th>Actions</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="u" items="${users}">
        <tr>
            <td>${u.id}</td>
            <td>${u.nom}</td>
            <td>${u.prenom}</td>
            <td>${u.email}</td>
            <td>${u.role}</td>
            <td>${u.telephone}</td>
            <td>
                <a href="?action=edit&id=${u.id}" class="btn btn-warning btn-sm">Modifier</a>
                <a href="?action=delete&id=${u.id}" class="btn btn-danger btn-sm">Supprimer</a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

</body>

