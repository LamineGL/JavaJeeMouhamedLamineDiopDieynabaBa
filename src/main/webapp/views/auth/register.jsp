<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Inscription Locataire</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-5">
<h2>Créer un compte</h2>
<c:if test="${not empty error}">
    <div class="alert alert-danger">${error}</div>
</c:if>

<form action="auth" method="post">
    <input type="hidden" name="action" value="register">
    <input type="hidden" name="role" value="LOCATAIRE">

    <div class="mb-3">
        <label>Nom</label>
        <input name="nom" class="form-control" required>
    </div>

    <div class="mb-3">
        <label>Prénom</label>
        <input name="prenom" class="form-control" required>
    </div>

    <div class="mb-3">
        <label>Email</label>
        <input type="email" name="email" class="form-control" required>
    </div>

    <div class="mb-3">
        <label>Téléphone</label>
        <input name="telephone" class="form-control">
    </div>

    <div class="mb-3">
        <label>Adresse</label>
        <input name="adresse" class="form-control" rows="3"></input>
    </div>
    <div class="mb-3">
        <label>Profession</label>
        <input name="profession" class="form-control" rows="3"></input>
    </div>

    <div class="mb-3">
        <label>Mot de passe</label>
        <input type="password" name="motDePasse" class="form-control" required>
    </div>

    <button class="btn btn-primary">S'inscrire</button>
    <a class="btn btn-link" href="locataires?action=login">Se connecter</a>
</form>
</body>
</html>