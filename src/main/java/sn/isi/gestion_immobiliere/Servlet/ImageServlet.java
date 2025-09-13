package sn.isi.gestion_immobiliere.Servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

@WebServlet("/images/unites/*")
public class ImageServlet extends HttpServlet {

    private String uploadPath;

    @Override
    public void init() {
        // Chemin vers le dossier des images
        uploadPath = getServletContext().getRealPath("") + File.separator + "images" + File.separator + "unites";
        System.out.println("ImageServlet initialized with path: " + uploadPath);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Extraire le nom du fichier de l'URL
        String pathInfo = request.getPathInfo();
        if (pathInfo == null || pathInfo.equals("/")) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        String fileName = pathInfo.substring(1); // Enlever le premier "/"
        File imageFile = new File(uploadPath, fileName);

        System.out.println("Requested image: " + fileName);
        System.out.println("Full path: " + imageFile.getAbsolutePath());
        System.out.println("File exists: " + imageFile.exists());

        if (!imageFile.exists() || !imageFile.isFile()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        // Déterminer le type MIME
        String mimeType = getServletContext().getMimeType(imageFile.getName());
        if (mimeType == null) {
            mimeType = "application/octet-stream";
        }

        response.setContentType(mimeType);
        response.setContentLength((int) imageFile.length());
        response.setHeader("Content-Disposition", "inline; filename=\"" + fileName + "\"");

        // Copier le fichier vers la réponse
        try (FileInputStream in = new FileInputStream(imageFile);
             OutputStream out = response.getOutputStream()) {

            byte[] buffer = new byte[4096];
            int length;
            while ((length = in.read(buffer)) > 0) {
                out.write(buffer, 0, length);
            }
        }
    }
}