package sn.isi.gestion_immobiliere.Servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import sn.isi.gestion_immobiliere.Dao.PaiementRepository;
import sn.isi.gestion_immobiliere.Dao.ContratLocationRepository;
import sn.isi.gestion_immobiliere.Entities.Paiement;
import sn.isi.gestion_immobiliere.Entities.ContratLocation;
import sn.isi.gestion_immobiliere.Entities.User;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/paiements")
public class PaiementServlet extends HttpServlet {

    private PaiementRepository paiementRepo;
    private ContratLocationRepository contratRepo;

    @Override
    public void init() throws ServletException {
        paiementRepo = new PaiementRepository();
        contratRepo = new ContratLocationRepository();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Vérifier la session
        HttpSession session = req.getSession(false);
        if (session == null) {
            resp.sendRedirect("login");
            return;
        }

        User currentUser = (User) session.getAttribute("user");
        if (currentUser == null) {
            resp.sendRedirect("login");
            return;
        }

        String action = req.getParameter("action");

        try {
            if (action == null) {
                // Afficher la page de paiement avec les contrats
                List<ContratLocation> contrats = getContratsForUser(currentUser);

                // Filtrer les contrats actifs seulement
                List<ContratLocation> contratsActifs = contrats.stream()
                        .filter(c -> "ACTIF".equals(c.getStatut()))
                        .collect(Collectors.toList());

                // Récupérer l'historique des paiements pour cet utilisateur
                List<Paiement> historiquePaiements = getPaiementsForUser(currentUser);

                req.setAttribute("contrats", contratsActifs);
                req.setAttribute("historiquesPaiements", historiquePaiements);
                req.setAttribute("currentUser", currentUser);

                System.out.println("=== DEBUG PAIEMENT ===");
                System.out.println("User: " + currentUser.getNom() + " (" + currentUser.getRole() + ")");
                System.out.println("Contrats actifs trouvés: " + contratsActifs.size());
                System.out.println("Historique paiements: " + historiquePaiements.size());

                req.getRequestDispatcher("/views/paiement/paiement_jstl.jsp").forward(req, resp);

            } else if (action.equals("delete") && "ADMIN".equals(currentUser.getRole())) {
                int id = Integer.parseInt(req.getParameter("id"));
                int result = paiementRepo.delete(id);

                if (result > 0) {
                    req.getSession().setAttribute("successMessage", "Paiement supprimé avec succès.");
                } else {
                    req.getSession().setAttribute("errorMessage", "Erreur lors de la suppression du paiement.");
                }
                resp.sendRedirect("paiements");

            } else {
                // Action non reconnue, rediriger vers la liste
                resp.sendRedirect("paiements");
            }

        } catch (Exception e) {
            System.err.println("Erreur dans PaiementServlet: " + e.getMessage());
            e.printStackTrace();
            req.getSession().setAttribute("errorMessage", "Une erreur est survenue: " + e.getMessage());
            resp.sendRedirect("paiements");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Vérifier la session
        HttpSession session = req.getSession(false);
        if (session == null) {
            resp.sendRedirect("login");
            return;
        }

        User currentUser = (User) session.getAttribute("user");
        if (currentUser == null) {
            resp.sendRedirect("login");
            return;
        }

        try {
            // Récupérer les paramètres du formulaire
            Long contratId = Long.parseLong(req.getParameter("contratId"));
            Double montant = Double.parseDouble(req.getParameter("montant"));
            String paymentMethod = req.getParameter("paymentMethod");

            // Paramètres optionnels selon la méthode de paiement
            String telephone = req.getParameter("telephone");
            String cardNumber = req.getParameter("cardNumber");
            String expiryDate = req.getParameter("expiryDate");
            String cvv = req.getParameter("cvv");

            // Récupérer le contrat pour vérifier les droits d'accès
            ContratLocation contrat = contratRepo.get(contratId.intValue());

            if (contrat == null) {
                req.getSession().setAttribute("errorMessage", "Contrat non trouvé.");
                resp.sendRedirect("paiements");
                return;
            }

            // Vérifier que l'utilisateur a le droit de payer pour ce contrat
            if (!canPayForContract(currentUser, contrat)) {
                req.getSession().setAttribute("errorMessage", "Vous n'êtes pas autorisé à payer pour ce contrat.");
                resp.sendRedirect("paiements");
                return;
            }

            // Créer le paiement
            Paiement paiement = new Paiement();
            paiement.setDatePaiement(LocalDate.now());
            paiement.setMontant(montant);
            paiement.setStatut("PAYE"); // ou "EN_ATTENTE" selon votre logique métier
            paiement.setContrat(contrat);

            // Ajouter des informations sur la méthode de paiement
            String methodeDescription = getMethodeDescription(paymentMethod, telephone, cardNumber);
            paiement.setMethodePaiement(methodeDescription);

            System.out.println("=== CREATION PAIEMENT ===");
            System.out.println("Contrat ID: " + contratId);
            System.out.println("Montant: " + montant);
            System.out.println("Méthode: " + paymentMethod);
            System.out.println("User: " + currentUser.getNom());

            int result = paiementRepo.add(paiement);

            if (result > 0) {
                req.getSession().setAttribute("successMessage",
                        "Paiement de " + String.format("%,.0f", montant) + " FCFA effectué avec succès pour le contrat #" + contratId + ".");

                // Log du succès
                System.out.println("Paiement créé avec succès - ID: " + result);
            } else {
                req.getSession().setAttribute("errorMessage", "Erreur lors du traitement du paiement.");
                System.err.println("Échec de la création du paiement");
            }

        } catch (NumberFormatException e) {
            req.getSession().setAttribute("errorMessage", "Données de paiement invalides.");
            System.err.println("Erreur de format dans les données: " + e.getMessage());
        } catch (Exception e) {
            System.err.println("Erreur lors de la création du paiement: " + e.getMessage());
            e.printStackTrace();
            req.getSession().setAttribute("errorMessage", "Erreur lors du traitement du paiement: " + e.getMessage());
        }

        resp.sendRedirect("paiements");
    }

    /**
     * Récupère les contrats selon le rôle de l'utilisateur
     */
    private List<ContratLocation> getContratsForUser(User user) {
        try {
            if ("LOCATAIRE".equals(user.getRole())) {
                return contratRepo.getByLocataireUserId(user.getId());
            } else if ("PROPRIETAIRE".equals(user.getRole())) {
                return contratRepo.getByProprietaire(user.getId());
            } else {
                // Admin peut voir tous les contrats
                return contratRepo.getAll();
            }
        } catch (Exception e) {
            System.err.println("Erreur dans getContratsForUser: " + e.getMessage());
            e.printStackTrace();
            return List.of();
        }
    }

    /**
     * Récupère l'historique des paiements pour un utilisateur
     */
    private List<Paiement> getPaiementsForUser(User user) {
        try {
            if ("ADMIN".equals(user.getRole())) {
                // Admin voit tous les paiements (limité aux 10 derniers)
                List<Paiement> allPaiements = paiementRepo.getAll();
                return allPaiements.stream()
                        .sorted((p1, p2) -> p2.getDatePaiement().compareTo(p1.getDatePaiement()))
                        .limit(10)
                        .collect(Collectors.toList());
            } else {
                // Pour les locataires et propriétaires, filtrer selon leurs contrats
                List<ContratLocation> userContracts = getContratsForUser(user);
                List<Integer> contractIds = userContracts.stream()
                        .map(ContratLocation::getId)
                        .collect(Collectors.toList());

                return paiementRepo.getAll().stream()
                        .filter(p -> p.getContrat() != null && contractIds.contains(p.getContrat().getId()))
                        .sorted((p1, p2) -> p2.getDatePaiement().compareTo(p1.getDatePaiement()))
                        .limit(5)
                        .collect(Collectors.toList());
            }
        } catch (Exception e) {
            System.err.println("Erreur dans getPaiementsForUser: " + e.getMessage());
            e.printStackTrace();
            return List.of();
        }
    }

    /**
     * Vérifie si l'utilisateur peut payer pour ce contrat
     */
    private boolean canPayForContract(User user, ContratLocation contrat) {
        if ("ADMIN".equals(user.getRole())) {
            return true;
        } else if ("LOCATAIRE".equals(user.getRole())) {
            return contrat.getLocataire() != null &&
                    contrat.getLocataire().getUser() != null &&
                    contrat.getLocataire().getUser().getId() == user.getId();
        } else if ("PROPRIETAIRE".equals(user.getRole())) {
            return contrat.getUnite() != null &&
                    contrat.getUnite().getImmeuble() != null &&
                    contrat.getUnite().getImmeuble().getProprietaire() != null &&
                    contrat.getUnite().getImmeuble().getProprietaire().getId() == user.getId();
        }
        return false;
    }

    /**
     * Génère une description de la méthode de paiement
     */
    private String getMethodeDescription(String paymentMethod, String telephone, String cardNumber) {
        switch (paymentMethod) {
            case "orange_money":
                return "Orange Money" + (telephone != null ? " (" + maskPhone(telephone) + ")" : "");
            case "wave":
                return "Wave" + (telephone != null ? " (" + maskPhone(telephone) + ")" : "");
            case "free_money":
                return "Free Money" + (telephone != null ? " (" + maskPhone(telephone) + ")" : "");
            case "carte_bancaire":
                return "Carte Bancaire" + (cardNumber != null ? " (**** " + cardNumber.substring(Math.max(0, cardNumber.length() - 4)) + ")" : "");
            default:
                return paymentMethod;
        }
    }

    /**
     * Masque partiellement un numéro de téléphone
     */
    private String maskPhone(String phone) {
        if (phone == null || phone.length() < 4) {
            return phone;
        }
        String cleaned = phone.replaceAll("\\s+", "");
        if (cleaned.length() >= 8) {
            return cleaned.substring(0, 2) + " *** ** " + cleaned.substring(cleaned.length() - 2);
        }
        return phone;
    }
}