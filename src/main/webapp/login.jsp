<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html><head>
  <title>Connexion</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head><body class="container mt-5">
<h2>Connexion</h2>
<c:if test="${not empty error}"><div class="alert alert-danger">${error}</div></c:if>
<form action="auth" method="post">
  <input type="hidden" name="action" value="login">
  <div class="mb-3"><label>Email</label><input type="email" name="email" class="form-control" required></div>
  <div class="mb-3"><label>Mot de passe</label><input type="password" name="password" class="form-control" required></div>
  <button class="btn btn-success">Se connecter</button>
  <a class="btn btn-link" href="auth?action=register">Créer un compte</a>
</form>
</body></html>
