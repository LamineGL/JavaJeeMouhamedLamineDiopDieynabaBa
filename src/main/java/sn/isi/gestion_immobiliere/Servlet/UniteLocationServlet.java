package sn.isi.gestion_immobiliere.Servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import sn.isi.gestion_immobiliere.Dao.UniteLocationRepository;
import sn.isi.gestion_immobiliere.Dao.ImmeubleRepository;
import sn.isi.gestion_immobiliere.Entities.UniteLocation;
import sn.isi.gestion_immobiliere.Entities.Immeuble;
import sn.isi.gestion_immobiliere.Entities.User;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.UUID;

@WebServlet(name = "uniteLocationServlet", value = "/unite")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class UniteLocationServlet extends HttpServlet {

    private UniteLocationRepository uniteLocationRepository;
    private ImmeubleRepository immeubleRepository;

    // Chemin pour stocker les images
    private static final String UPLOAD_DIRECTORY = "images/unites";
    private String uploadPath;

    @Override
    public void init() {
        uniteLocationRepository = new UniteLocationRepository();
        immeubleRepository = new ImmeubleRepository();

        // Initialiser le chemin d'upload
        uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIRECTORY;

        // Créer le dossier s'il n'existe pas
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }
    }

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String action = (request.getParameter("action") == null) ? "list" : request.getParameter("action");
        String searchNumero = request.getParameter("searchNumero");
        String idStr = request.getParameter("id");
        List<UniteLocation> unites;

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect("login");
            return;
        }

        User currentUser = (User) session.getAttribute("user");

        try {
            switch (action) {
                case "add":
                    List<Immeuble> immeubles = immeubleRepository.getByProprietaire(currentUser.getId());
                    request.setAttribute("immeubles", immeubles);
                    request.getRequestDispatcher("/views/unite/addUnite_jstl.jsp").forward(request, response);
                    break;

                case "delete":
                    if (idStr != null) {
                        int id = Integer.parseInt(idStr);
                        // Récupérer l'unité pour supprimer l'image associée
                        UniteLocation unite = uniteLocationRepository.get(id);
                        if (unite != null && unite.getImage() != null) {
                            deleteImageFile(unite.getImage());
                        }
                        uniteLocationRepository.delete(id);
                    }
                    response.sendRedirect("unite");
                    break;

                case "edit":
                    if (idStr != null) {
                        int id = Integer.parseInt(idStr);
                        UniteLocation unite = uniteLocationRepository.get(id);
                        List<Immeuble> immeublesList = immeubleRepository.getAll();
                        request.setAttribute("unite", unite);
                        request.setAttribute("immeubles", immeublesList);
                        request.getRequestDispatcher("views/unite/editUnite_jstl.jsp").forward(request, response);
                    }
                    break;

                case "list":
                    if(currentUser.getRole().equals("PROPRIETAIRE")){
                        unites = (searchNumero != null && !searchNumero.isBlank())
                                ? uniteLocationRepository.search(searchNumero)
                                : uniteLocationRepository.getByProprietaire(currentUser.getId());
                    }else{
                        unites = (searchNumero != null && !searchNumero.isBlank())
                                ? uniteLocationRepository.search(searchNumero)
                                : uniteLocationRepository.getAll();
                    }

                    request.setAttribute("unite", unites);
                    request.getRequestDispatcher("views/unite/unite_jstl.jsp").forward(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Une erreur s'est produite : " + e.getMessage());
            request.getRequestDispatcher("views/error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String action = request.getParameter("action");

            // Récupérer les données du formulaire
            String numeroUniteStr = request.getParameter("numeroUnite");
            String nombrePieceStr = request.getParameter("nombrePiece");
            String superficieStr = request.getParameter("superficie");
            String loyerMensuelStr = request.getParameter("loyerMensuel");
            String immeubleIdStr = request.getParameter("immeubleId");

            // Validation des paramètres
            if (numeroUniteStr == null || numeroUniteStr.trim().isEmpty()) {
                request.setAttribute("errorMessage", "Le numéro d'unité est obligatoire");
                List<Immeuble> immeubles = immeubleRepository.getAll();
                request.setAttribute("immeubles", immeubles);
                request.getRequestDispatcher("views/unite/addUnite_jstl.jsp").forward(request, response);
                return;
            }

            if (immeubleIdStr == null || immeubleIdStr.trim().isEmpty()) {
                request.setAttribute("errorMessage", "L'immeuble est obligatoire");
                List<Immeuble> immeubles = immeubleRepository.getAll();
                request.setAttribute("immeubles", immeubles);
                request.getRequestDispatcher("views/unite/addUnite_jstl.jsp").forward(request, response);
                return;
            }

            int numeroUnite = Integer.parseInt(numeroUniteStr);
            int nombrePiece = Integer.parseInt(nombrePieceStr);
            Double superficie = Double.parseDouble(superficieStr);
            Double loyerMensuel = Double.parseDouble(loyerMensuelStr);
            int immeubleId = Integer.parseInt(immeubleIdStr);

            Immeuble immeuble = immeubleRepository.get(immeubleId);

            // Gestion de l'upload d'image
            String imageName = null;
            Part imagePart = request.getPart("image");

            if (imagePart != null && imagePart.getSize() > 0) {
                // Vérifier le type de fichier
                String contentType = imagePart.getContentType();
                if (contentType != null && contentType.startsWith("image/unites")) {
                    imageName = uploadImage(imagePart);
                } else {
                    request.setAttribute("errorMessage", "Seuls les fichiers image sont autorisés");
                    List<Immeuble> immeubles = immeubleRepository.getAll();
                    request.setAttribute("immeubles", immeubles);
                    request.getRequestDispatcher("views/unite/addUnite_jstl.jsp").forward(request, response);
                    return;
                }
            }

            if ("update".equals(action)) {
                // Logique de modification
                String idStr = request.getParameter("id");
                if (idStr != null) {
                    int id = Integer.parseInt(idStr);
                    UniteLocation unite = uniteLocationRepository.get(id);
                    if (unite != null) {
                        // Si une nouvelle image est uploadée, supprimer l'ancienne
                        if (imageName != null && unite.getImage() != null) {
                            deleteImageFile(unite.getImage());
                        }

                        unite.setNumeroUnite(numeroUnite);
                        unite.setNombrePiece(nombrePiece);
                        unite.setSuperficie(superficie);
                        unite.setLoyerMensuel(loyerMensuel);
                        unite.setImmeuble(immeuble);

                        // Mettre à jour l'image seulement si une nouvelle a été uploadée
                        if (imageName != null) {
                            unite.setImage(imageName);
                        }

                        uniteLocationRepository.update(unite);
                    }
                }
            } else {
                // Logique d'ajout
                UniteLocation unite = new UniteLocation(numeroUnite, nombrePiece, superficie, loyerMensuel, immeuble);
                if (imageName != null) {
                    unite.setImage(imageName);
                }
                uniteLocationRepository.add(unite);
            }

            response.sendRedirect("unite");
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Les valeurs numériques doivent être valides");
            List<Immeuble> immeubles = immeubleRepository.getAll();
            request.setAttribute("immeubles", immeubles);
            request.getRequestDispatcher("views/unite/addUnite_jstl.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Une erreur s'est produite lors de l'opération : " + e.getMessage());
            List<Immeuble> immeubles = immeubleRepository.getAll();
            request.setAttribute("immeubles", immeubles);
            request.getRequestDispatcher("views/unite/addUnite_jstl.jsp").forward(request, response);
        }
    }

    /**
     * Upload une image et retourne le nom du fichier généré
     */
    private String uploadImage(Part imagePart) throws IOException {
        // Générer un nom unique pour l'image
        String originalFileName = imagePart.getSubmittedFileName();
        String fileExtension = originalFileName.substring(originalFileName.lastIndexOf("."));
        String uniqueFileName = UUID.randomUUID().toString() + fileExtension;

        // Chemin complet du fichier
        String filePath = uploadPath + File.separator + uniqueFileName;

        // Sauvegarder le fichier
        imagePart.write(filePath);

        return uniqueFileName;
    }

    /**
     * Supprimer un fichier image
     */
    private void deleteImageFile(String imageName) {
        if (imageName != null && !imageName.isEmpty()) {
            try {
                Path imagePath = Paths.get(uploadPath + File.separator + imageName);
                Files.deleteIfExists(imagePath);
            } catch (IOException e) {
                System.err.println("Erreur lors de la suppression de l'image : " + e.getMessage());
            }
        }
    }
}