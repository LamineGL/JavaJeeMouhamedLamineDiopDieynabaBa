<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<body class="bg-gradient-to-br from-blue-50 to-white font-sans min-h-screen">
<%@include file="../../navbar/navbar.jsp"%>

<h2>Modifier un Utilisateur</h2>

<form method="post" action="user">
    <input type="hidden" name="action" value="update"/>
    <input type="hidden" name="id" value="${user.id}"/>

    <div class="mb-3">
        <label>Nom</label>
        <input type="text" name="nom" class="form-control" value="${user.nom}" required/>
    </div>
    <div class="mb-3">
        <label>Prénom</label>
        <input type="text" name="prenom" class="form-control" value="${user.prenom}" required/>
    </div>
    <div class="mb-3">
        <label>Email</label>
        <input type="email" name="email" class="form-control" value="${user.email}" required/>
    </div>
    <div class="mb-3">
        <label>Mot de passe</label>
        <input type="password" name="motDePasse" class="form-control" value="${user.motDePasse}" required/>
    </div>
    <div class="mb-3">
        <label>Rôle</label>
        <select name="role" class="form-select" required>
            <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
            <option value="PROPRIETAIRE" ${user.role == 'PROPRIETAIRE' ? 'selected' : ''}>PROPRIETAIRE</option>
            <option value="LOCATAIRE" ${user.role == 'LOCATAIRE' ? 'selected' : ''}>LOCATAIRE</option>
        </select>
    </div>
    <div class="mb-3">
        <label>Téléphone</label>
        <input type="text" name="telephone" class="form-control" value="${user.telephone}"/>
    </div>
    <button type="submit" class="btn btn-primary">Mettre à jour</button>
    <a href="user" class="btn btn-secondary">Annuler</a>
</form>

</body>

