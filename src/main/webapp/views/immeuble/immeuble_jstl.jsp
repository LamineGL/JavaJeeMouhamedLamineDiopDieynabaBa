<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<body class="bg-gradient-to-br from-blue-50 to-white font-sans min-h-screen">
<%@include file="../../navbar/navbar.jsp"%>

<h2>Liste des Immeubles</h2>
<a href="immeuble?action=add" class= "btn btn-primary mb-3"> Ajouter un immeuble </a>

<table class="table table-bordered table-striped">
    <thead class="table-dark">
    <tr>
        <th>ID</th>
        <th>Nom</th>
        <th>Adresse</th>
        <th>Description</th>
        <th>Équipements</th>
        <th>Nombre d’unités</th>
        <th>Propriétaire</th>
        <th>Actions</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="i" items="${immeubles}">
        <tr>
            <td>${i.id}</td>
            <td>${i.nom}</td>
            <td>${i.adresse}</td>
            <td>${i.description}</td>
            <td>${i.equipements}</td>
            <td>${i.nombreUnite}</td>
            <td>${i.proprietaire.prenom} ${i.proprietaire.nom}</td>
            <td>
                <a href="?action=edit&id=${i.id}" class="btn btn-warning btn-sm">Modifier</a>
                <a href="?action=delete&id=${i.id}" class="btn btn-danger btn-sm">Supprimer</a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

</body>
