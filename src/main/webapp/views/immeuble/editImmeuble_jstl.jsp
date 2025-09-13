<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<body class="bg-gradient-to-br from-blue-50 to-white font-sans min-h-screen">
<%@include file="../../navbar/navbar.jsp"%>

<h2>Modifier l’Immeuble</h2>

<form action="immeuble?action=update&id=${immeuble.id}" method="post">
    <div class="mb-3">
        <label class="form-label">Nom</label>
        <input type="text" name="nom" value="${immeuble.nom}" class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Adresse</label>
        <input type="text" name="adresse" value="${immeuble.adresse}" class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Description</label>
        <textarea name="description" class="form-control" rows="3">${immeuble.description}</textarea>
    </div>

    <div class="mb-3">
        <label class="form-label">Équipements</label>
        <input type="text" name="equipements" value="${immeuble.equipements}" class="form-control">
    </div>

    <div class="mb-3">
        <label class="form-label">Nombre d’unités</label>
        <input type="number" name="nombreUnite" value="${immeuble.nombreUnite}" class="form-control" required>
    </div>

    <button type="submit" class="btn btn-success">Enregistrer</button>
    <a href="" class="btn btn-secondary">Annuler</a>
</form>

</body>
