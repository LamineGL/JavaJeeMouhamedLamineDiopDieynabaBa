<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Ajouter une Unité de Location</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    .image-preview {
      max-width: 300px;
      max-height: 200px;
      border: 2px dashed #dee2e6;
      border-radius: 10px;
      padding: 20px;
      text-align: center;
      margin-top: 10px;
      background-color: #f8f9fa;
    }

    .image-preview img {
      max-width: 100%;
      max-height: 150px;
      border-radius: 5px;
      box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    }

    .upload-area {
      border: 2px dashed #007bff;
      border-radius: 10px;
      padding: 30px;
      text-align: center;
      background-color: #f8f9fa;
      transition: all 0.3s ease;
      cursor: pointer;
    }

    .upload-area:hover {
      background-color: #e3f2fd;
      border-color: #0056b3;
    }

    .upload-area.dragover {
      background-color: #e3f2fd;
      border-color: #0056b3;
      transform: scale(1.02);
    }

    .form-container {
      max-width: 800px;
      margin: 0 auto;
      background: white;
      border-radius: 15px;
      box-shadow: 0 4px 20px rgba(0,0,0,0.1);
      padding: 30px;
    }

    .section-title {
      color: #495057;
      border-bottom: 2px solid #007bff;
      padding-bottom: 10px;
      margin-bottom: 20px;
    }

    .required-field::after {
      content: " *";
      color: red;
    }
  </style>
</head>
<body class="bg-gradient-to-br from-blue-50 to-white font-sans min-h-screen">

<%@include file="../../navbar/navbar.jsp"%>

<div class="container mt-4">
  <div class="row">
    <div class="col-12">
      <div class="form-container">
        <h2 class="text-center mb-4">
          <i class="fas fa-plus-circle text-primary"></i>
          Ajouter une Unité de Location
        </h2>

        <!-- Affichage des erreurs -->
        <c:if test="${not empty errorMessage}">
          <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fas fa-exclamation-triangle"></i>
              ${errorMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
          </div>
        </c:if>

        <form action="unite" method="post" enctype="multipart/form-data" id="uniteForm">

          <!-- Section: Informations générales -->
          <h4 class="section-title">
            <i class="fas fa-info-circle"></i> Informations générales
          </h4>

          <div class="row">
            <div class="col-md-6">
              <div class="mb-3">
                <label class="form-label required-field">Numéro d'unité</label>
                <input type="number"
                       name="numeroUnite"
                       class="form-control"
                       required
                       min="1"
                       placeholder="Ex: 101, 205..."
                       value="${param.numeroUnite}">
                <div class="form-text">Numéro unique pour identifier l'unité</div>
              </div>
            </div>

            <div class="col-md-6">
              <div class="mb-3">
                <label class="form-label required-field">Nombre de pièces</label>
                <select name="nombrePiece" class="form-select" required>
                  <option value="">Sélectionnez...</option>
                  <option value="1" ${param.nombrePiece == '1' ? 'selected' : ''}>1 pièce (Studio)</option>
                  <option value="2" ${param.nombrePiece == '2' ? 'selected' : ''}>2 pièces</option>
                  <option value="3" ${param.nombrePiece == '3' ? 'selected' : ''}>3 pièces</option>
                  <option value="4" ${param.nombrePiece == '4' ? 'selected' : ''}>4 pièces</option>
                  <option value="5" ${param.nombrePiece == '5' ? 'selected' : ''}>5 pièces</option>
                  <option value="6" ${param.nombrePiece == '6' ? 'selected' : ''}>6+ pièces</option>
                </select>
              </div>
            </div>
          </div>

          <div class="row">
            <div class="col-md-6">
              <div class="mb-3">
                <label class="form-label required-field">Superficie (m²)</label>
                <div class="input-group">
                  <input type="number"
                         step="0.01"
                         name="superficie"
                         class="form-control"
                         required
                         min="1"
                         placeholder="Ex: 45.50"
                         value="${param.superficie}">
                  <span class="input-group-text">m²</span>
                </div>
              </div>
            </div>

            <div class="col-md-6">
              <div class="mb-3">
                <label class="form-label required-field">Loyer mensuel</label>
                <div class="input-group">
                  <input type="number"
                         step="0.01"
                         name="loyerMensuel"
                         class="form-control"
                         required
                         min="1"
                         placeholder="Ex: 125000"
                         value="${param.loyerMensuel}">
                  <span class="input-group-text">FCFA</span>
                </div>
              </div>
            </div>
          </div>

          <div class="mb-4">
            <label class="form-label required-field">Immeuble</label>
            <select name="immeubleId" class="form-select" required>
              <option value="">Sélectionnez un immeuble...</option>
              <c:forEach var="i" items="${immeubles}">
                <option value="${i.id}" ${param.immeubleId == i.id ? 'selected' : ''}>
                    ${i.nom} - ${i.adresse}
                </option>
              </c:forEach>
            </select>
            <c:if test="${empty immeubles}">
              <div class="form-text text-warning">
                <i class="fas fa-exclamation-triangle"></i>
                Aucun immeuble disponible. <a href="immeuble?action=add">Créer un immeuble</a> d'abord.
              </div>
            </c:if>
          </div>

          <!-- Section: Image -->
          <h4 class="section-title">
            <i class="fas fa-camera"></i> Image de l'unité
          </h4>

          <div class="mb-4">
            <label class="form-label">Photo de l'unité (optionnel)</label>

            <!-- Zone de drop/upload -->
            <div class="upload-area" id="uploadArea" onclick="document.getElementById('imageInput').click()">
              <div id="uploadContent">
                <i class="fas fa-cloud-upload-alt fa-3x text-primary mb-3"></i>
                <h5>Glissez votre image ici</h5>
                <p class="text-muted">ou cliquez pour sélectionner un fichier</p>
                <small class="text-muted">
                  Formats acceptés: JPG, PNG, GIF | Taille max: 10MB
                </small>
              </div>
            </div>

            <input type="file"
                   id="imageInput"
                   name="image"
                   accept="image/*"
                   style="display: none;">

            <!-- Prévisualisation -->
            <div id="imagePreview" class="image-preview" style="display: none;">
              <img id="previewImg" src="" alt="Prévisualisation">
              <div class="mt-2">
                <button type="button" class="btn btn-outline-danger btn-sm" onclick="removeImage()">
                  <i class="fas fa-trash"></i> Supprimer
                </button>
              </div>
            </div>
          </div>

          <!-- Boutons d'action -->
          <div class="d-flex justify-content-between">
            <a href="unite" class="btn btn-outline-secondary">
              <i class="fas fa-arrow-left"></i> Retour à la liste
            </a>
            <div>
              <button type="reset" class="btn btn-outline-warning me-2">
                <i class="fas fa-undo"></i> Réinitialiser
              </button>
              <button type="submit" class="btn btn-primary">
                <i class="fas fa-save"></i> Ajouter l'unité
              </button>
            </div>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<!-- Font Awesome -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/js/all.min.js"></script>

<script>
  document.addEventListener('DOMContentLoaded', function() {
    const uploadArea = document.getElementById('uploadArea');
    const imageInput = document.getElementById('imageInput');
    const imagePreview = document.getElementById('imagePreview');
    const previewImg = document.getElementById('previewImg');
    const uploadContent = document.getElementById('uploadContent');

    // Gestion du drag and drop
    uploadArea.addEventListener('dragover', function(e) {
      e.preventDefault();
      uploadArea.classList.add('dragover');
    });

    uploadArea.addEventListener('dragleave', function(e) {
      e.preventDefault();
      uploadArea.classList.remove('dragover');
    });

    uploadArea.addEventListener('drop', function(e) {
      e.preventDefault();
      uploadArea.classList.remove('dragover');

      const files = e.dataTransfer.files;
      if (files.length > 0) {
        handleFileSelect(files[0]);
      }
    });

    // Gestion de la sélection de fichier
    imageInput.addEventListener('change', function(e) {
      if (e.target.files.length > 0) {
        handleFileSelect(e.target.files[0]);
      }
    });

    function handleFileSelect(file) {
      // Vérifier le type de fichier
      if (!file.type.startsWith('image/')) {
        alert('Veuillez sélectionner un fichier image (JPG, PNG, GIF).');
        return;
      }

      // Vérifier la taille (10MB max)
      if (file.size > 10 * 1024 * 1024) {
        alert('Le fichier est trop volumineux. Taille maximum: 10MB.');
        return;
      }

      // Afficher la prévisualisation
      const reader = new FileReader();
      reader.onload = function(e) {
        previewImg.src = e.target.result;
        uploadContent.style.display = 'none';
        imagePreview.style.display = 'block';
      };
      reader.readAsDataURL(file);

      // Assigner le fichier à l'input
      const dt = new DataTransfer();
      dt.items.add(file);
      imageInput.files = dt.files;
    }

    // Fonction pour supprimer l'image
    window.removeImage = function() {
      imageInput.value = '';
      uploadContent.style.display = 'block';
      imagePreview.style.display = 'none';
      uploadArea.classList.remove('dragover');
    };

    // Validation du formulaire
    document.getElementById('uniteForm').addEventListener('submit', function(e) {
      const numeroUnite = document.querySelector('input[name="numeroUnite"]').value;
      const nombrePiece = document.querySelector('select[name="nombrePiece"]').value;
      const superficie = document.querySelector('input[name="superficie"]').value;
      const loyerMensuel = document.querySelector('input[name="loyerMensuel"]').value;
      const immeubleId = document.querySelector('select[name="immeubleId"]').value;

      if (!numeroUnite || !nombrePiece || !superficie || !loyerMensuel || !immeubleId) {
        e.preventDefault();
        alert('Veuillez remplir tous les champs obligatoires.');
        return false;
      }

      // Validation des valeurs numériques
      if (parseFloat(superficie) <= 0) {
        e.preventDefault();
        alert('La superficie doit être supérieure à 0.');
        return false;
      }

      if (parseFloat(loyerMensuel) <= 0) {
        e.preventDefault();
        alert('Le loyer mensuel doit être supérieur à 0.');
        return false;
      }
    });
  });
</script>

</body>
</html>