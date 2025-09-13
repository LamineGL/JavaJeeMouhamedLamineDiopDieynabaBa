package sn.isi.gestion_immobiliere.Servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import sn.isi.gestion_immobiliere.Dao.ImmeubleRepository;
import sn.isi.gestion_immobiliere.Dao.UserRepository;
import sn.isi.gestion_immobiliere.Entities.Immeuble;
import sn.isi.gestion_immobiliere.Entities.User;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "immeubleServlet", value = "/immeuble")
public class ImmeubleServlet extends HttpServlet {


    private ImmeubleRepository immeubleRepository;
    private UserRepository userRepository;

    @Override
    public void init() {
        immeubleRepository = new ImmeubleRepository();
        userRepository = new UserRepository();
    }

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String action = (request.getParameter("action") == null) ? "list" : request.getParameter("action");
        String searchNom = request.getParameter("searchNom");
        String idStr = request.getParameter("id");
        // NE PAS créer de session si elle n'existe pas
        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect("login");
            return;
        }

        User currentUser = (User) session.getAttribute("user");
        List<Immeuble> immeubles;

        try {
            switch (action) {
                case "add":
                    // Correction 2: Chemin vers les JSP dans le dossier views
                    request.getRequestDispatcher("/views/immeuble/addImmeuble_jstl.jsp").forward(request, response);
                    break;

                case "delete":
                    if (idStr != null) {
                        int id = Integer.parseInt(idStr);
                        immeubleRepository.delete(id);
                    }
                    // Correction 3: Redirection vers le bon chemin
                    response.sendRedirect("immeuble");
                    break;

                case "edit":
                    if (idStr != null) {
                        int id = Integer.parseInt(idStr);
                        Immeuble immeuble = immeubleRepository.get(id);
                        request.setAttribute("immeuble", immeuble);
                        request.getRequestDispatcher("views/immeuble/editImmeuble_jstl.jsp").forward(request, response);
                    }
                    break;

                case "list":
                    if(currentUser.getRole().equals("PROPRIETAIRE")){
                        immeubles = (searchNom != null && !searchNom.isBlank())
                                ? immeubleRepository.search(searchNom)
                                : immeubleRepository.getByProprietaire(currentUser.getId());
                    }else {
                        immeubles = (searchNom != null && !searchNom.isBlank())
                                ? immeubleRepository.search(searchNom)
                                : immeubleRepository.getAll();
                    }

                    request.setAttribute("immeubles", immeubles);
                    // Correction 4: Chemin vers la JSP dans le dossier views
                    request.getRequestDispatcher("views/immeuble/immeuble_jstl.jsp").forward(request, response);
                    break;
            }
        } catch (Exception e) {
            // Correction 5: Gestion des erreurs
            e.printStackTrace();
            request.setAttribute("errorMessage", "Une erreur s'est produite : " + e.getMessage());
            request.getRequestDispatcher("views/error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // NE PAS créer de session si elle n'existe pas
        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect("login");
            return;
        }

        User currentUser = (User) session.getAttribute("user");
        try {
            // AJOUTEZ CETTE LIGNE
            String action = request.getParameter("action");

            // Récupérer les données du formulaire
            String nom = request.getParameter("nom");
            String adresse = request.getParameter("adresse");
            String description = request.getParameter("description");
            String equipements = request.getParameter("equipements");
            String nombreUniteStr = request.getParameter("nombreUnite");
            int idProprietaire = currentUser.getId();
            User proprietaire = userRepository.get(idProprietaire);

            // Validation des paramètres
            if (nom == null || nom.trim().isEmpty()) {
                request.setAttribute("errorMessage", "Le nom est obligatoire");
                request.getRequestDispatcher("views/immeuble/addImmeuble_jstl.jsp").forward(request, response);
                return;
            }

            if (nombreUniteStr == null || nombreUniteStr.trim().isEmpty()) {
                request.setAttribute("errorMessage", "Le nombre d'unités est obligatoire");
                request.getRequestDispatcher("views/immeuble/addImmeuble_jstl.jsp").forward(request, response);
                return;
            }

            int nombreUnite = Integer.parseInt(nombreUniteStr);

            // AJOUTEZ CETTE SECTION COMPLÈTE
            if ("update".equals(action)) {
                // Logique de modification
                String idStr = request.getParameter("id");
                if (idStr != null) {
                    int id = Integer.parseInt(idStr);
                    Immeuble immeuble = immeubleRepository.get(id);
                    if (immeuble != null) {
                        immeuble.setNom(nom);
                        immeuble.setAdresse(adresse);
                        immeuble.setDescription(description);
                        immeuble.setEquipements(equipements);
                        immeuble.setNombreUnite(nombreUnite);
                        immeubleRepository.update(immeuble);
                    }
                }
            } else {
                // Logique d'ajout (votre code existant)
                Immeuble immeuble = new Immeuble(nom, adresse, description, equipements, nombreUnite, proprietaire);
                immeubleRepository.add(immeuble);
            }

            // Rediriger vers la liste
            response.sendRedirect("immeuble");
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Le nombre d'unités doit être un nombre valide");
            request.getRequestDispatcher("views/immeuble/addImmeuble_jstl.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Une erreur s'est produite lors de l'ajout : " + e.getMessage());
            request.getRequestDispatcher("views/immeuble/addImmeuble_jstl.jsp").forward(request, response);
        }
    }}