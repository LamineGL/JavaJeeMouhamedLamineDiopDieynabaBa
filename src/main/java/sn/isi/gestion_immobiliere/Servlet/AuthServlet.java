package sn.isi.gestion_immobiliere.Servlet;

import sn.isi.gestion_immobiliere.Dao.LocataireRepository;
import sn.isi.gestion_immobiliere.Dao.UserRepository;
import sn.isi.gestion_immobiliere.Entities.Locataire;
import sn.isi.gestion_immobiliere.Entities.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "authServlet", value = "/auth")
public class AuthServlet extends HttpServlet {

    private UserRepository userRepository;
    private LocataireRepository locataireRepo;

    @Override
    public void init() {
        userRepository = new UserRepository();
        locataireRepo = new LocataireRepository();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action") == null ? "login" : request.getParameter("action");

        switch (action) {
            case "register":
                request.getRequestDispatcher("/views/auth/register.jsp").forward(request, response);
                break;
            case "logout":
                request.getSession().invalidate();
                request.getRequestDispatcher("login.jsp");
                break;
            default: // login
                request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("register".equals(action)) {
            String nom = request.getParameter("nom");
            String prenom = request.getParameter("prenom");
            String email = request.getParameter("email");
            String mdp = request.getParameter("motDePasse");
            String tel = request.getParameter("telephone");
            String adresse = request.getParameter("adresse");
            String profession = request.getParameter("profession");
            User user =  new User(nom, prenom, email, mdp, "LOCATAIRE", tel);
            userRepository.add(user);
            user = userRepository.getByEmail(user.getEmail());
            Locataire locataire = new Locataire(profession, adresse, user.getId(), user);
            locataireRepo.add(locataire);
            response.sendRedirect("login.jsp");

        } else if ("login".equals(action)) {
            String email = request.getParameter("email");
            String mdp = request.getParameter("password");

           User user = userRepository.login(email, mdp);
            System.out.println(user);
            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                session.setAttribute("userId", user.getId());
                session.setAttribute("userRole", user.getRole());
                session.setAttribute("userName", user.getPrenom() + " " + user.getNom());

                // Définir la durée de vie de la session (30 minutes)
                session.setMaxInactiveInterval(30 * 60);

                // REDIRECTION SELON LE RÔLE
                String redirectUrl = getRedirectUrlByRole(user.getRole());
                response.sendRedirect(redirectUrl);

            } else {
                request.setAttribute("errorMessage", "Email ou mot de passe incorrect !");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        }
    }

    private String getRedirectUrlByRole(String role) {
        return switch (role) {
            case "ADMIN" -> "dashboard/admin_jstl.jsp";
            case "PROPRIETAIRE" -> "dashboard/proprietaireIndex.jsp";
            case "LOCATAIRE" -> "locataireIndex";
            default ->
                // Fallback vers une page générique
                    "dashboard/index.jsp";
        };
    }
}
