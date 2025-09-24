package servlets;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "UsuariosServlet", urlPatterns = {"/UsuariosServlet"})
public class UsuariosServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet UsuariosServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet UsuariosServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }
    
    protected void processParameterErrorRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
        response.setContentType("text/html;charset=UTF-8");
        try(PrintWriter out = response.getWriter()){
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet UsuariosServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>No se encontró el parámetro nombre</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)throws ServletException, IOException {
        String nombre = request.getParameter("txt_name");
        if(nombre == null || nombre.isBlank()){
            processParameterErrorRequest(request, response);
            return;
        }
        String message = String.format("Bienvenido %s!", nombre);
        response.setContentType("application/json;charset=UTF-8");
        try(PrintWriter out = response.getWriter()){
            // Corregido para que el JSON tenga comillas en el mensaje
            out.println("{ \"mensaje\": \"" + message + "\" }");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String nombre = request.getParameter("txt_name");
        String pseudonico = request.getParameter("txt_nickname");
        String correo = request.getParameter("txt_mail");
        String contrasenia = request.getParameter("txt_password");
        String estado = request.getParameter("radios_estados");
        String tipoCuenta = request.getParameter("sel_account");
        String fechaNacimiento = request.getParameter("txt_dob");
        String terminos = request.getParameter("chk_tyc");
        
        // Se agrega verificación de que terminos no sea null para evitar NullPointerException
        if(terminos != null && terminos.equalsIgnoreCase("aceptado")){
            String content = String.format(""
                                           + "Usuario registrado <br/>"
                                           + "Nombre: %s <br/>"
                                           + "Correo: %s <br/>"
                                           + "Contraseña: ******** <br/>"
                                           + "Estado: %s <br/>"
                                           + "Tipo de cuenta: %s <br/>"
                                           + "Fecha de nacimiento: %s <br/>"
                                           , nombre, correo, estado, tipoCuenta, fechaNacimiento);
            response.setContentType("text/html;charset=UTF-8");
            try(PrintWriter out = response.getWriter()){
                out.println("<!DOCTYPE html>");
                out.println("<html>");
                out.println("<head>");
                out.println("<title>Servlet UsuariosServlet</title>");
                out.println("</head>");
                out.println("<body>");
                out.println("<h1>Usuario Registrado</h1>");
                out.println(content);  // Imprimir el contenido con datos del usuario
                out.println("</body>");
                out.println("</html>");
            }
        } else {
            // Si no aceptó términos, no hacer nada o podrías añadir un mensaje de error aquí
            processRequest(request, response);
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}
