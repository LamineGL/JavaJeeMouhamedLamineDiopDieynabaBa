<%@ page contentType="text/html;charset=UTF-8" language="java" %>


<body class="bg-gradient-to-br from-blue-50 to-white font-sans min-h-screen">
<%@include file="../../navbar/navbar.jsp"%>

<h2>Ajouter un Immeuble</h2>

<form action="immeuble" method="post">
    <div class="mb-3">
        <label class="form-label">Nom</label>
        <input type="text" name="nom" class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Adresse</label>
        <input type="text" name="adresse" class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Description</label>
        <textarea name="description" class="form-control" rows="3"></textarea>
    </div>

    <div class="mb-3">
        <label class="form-label">Équipements</label>
        <textarea name="equipements" class="form-control" rows="3"></textarea>
    </div>

    <div class="mb-3">
        <label class="form-label">Nombre d’unités</label>
        <input type="number" name="nombreUnite" class="form-control" required>
    </div>

    <button type="submit" class="btn btn-primary">Ajouter</button>
    <a href="immeuble" class="btn btn-secondary">Annuler</a>
</form>

</body>
