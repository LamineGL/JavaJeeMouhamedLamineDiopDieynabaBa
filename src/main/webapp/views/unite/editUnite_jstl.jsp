<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<body class="bg-gradient-to-br from-blue-50 to-white font-sans min-h-screen">
<%@include file="../../navbar/navbar.jsp"%>

<h2>Modifier l'Unité de Location</h2>

<form action="unite?action=update&id=${unite.id}" method="post">
    <div class="mb-3">
        <label class="form-label">Numéro d'unité</label>
        <input type="number" name="numeroUnite" value="${unite.numeroUnite}" class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Nombre de pièces</label>
        <input type="number" name="nombrePiece" value="${unite.nombrePiece}" class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Superficie (m²)</label>
        <input type="number" step="0.01" name="superficie" value="${unite.superficie}" class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Loyer mensuel</label>
        <input type="number" step="0.01" name="loyerMensuel" value="${unite.loyerMensuel}" class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Immeuble</label>
        <select name="immeubleId" class="form-select" required>
            <c:forEach var="i" items="${immeubles}">
                <option value="${i.id}" ${i.id == unite.immeuble.id ? "selected" : ""}>${i.nom} - ${i.adresse}</option>
            </c:forEach>
        </select>
    </div>

    <button type="submit" class="btn btn-success">Enregistrer</button>
    <a href="" class="btn btn-secondary">Annuler</a>
</form>

</body>
