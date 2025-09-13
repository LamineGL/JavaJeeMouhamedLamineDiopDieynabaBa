<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<body class="bg-gradient-to-br from-blue-50 to-white font-sans min-h-screen">
<%@include file="../../navbar/navbar.jsp"%>

<h2>Ajouter un Utilisateur</h2>

<form method="post" action="user">
  <div class="mb-3">
    <label>Nom</label>
    <input type="text" name="nom" class="form-control" required/>
  </div>
  <div class="mb-3">
    <label>Prénom</label>
    <input type="text" name="prenom" class="form-control" required/>
  </div>
  <div class="mb-3">
    <label>Email</label>
    <input type="email" name="email" class="form-control" required/>
  </div>
  <div class="mb-3">
    <label>Mot de passe</label>
    <input type="password" name="motDePasse" class="form-control" required/>
  </div>
  <div class="mb-3">
    <label>Rôle</label>
    <select name="role" class="form-select" required>
      <option value="ADMIN">ADMIN</option>
      <option value="PROPRIETAIRE">PROPRIETAIRE</option>
      <option value="LOCATAIRE">LOCATAIRE</option>
    </select>
  </div>
  <div class="mb-3">
    <label>Téléphone</label>
    <input type="text" name="telephone" class="form-control"/>
  </div>
  <button type="submit" class="btn btn-success">Enregistrer</button>
  <a href="user" class="btn btn-secondary">Annuler</a>
</form>

</body>
