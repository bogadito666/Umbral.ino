package controller;

import dao.UsuarioDAO;
import model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/AuthServlet")
public class AuthServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");

        if ("login".equals(accion)) {
            String email = request.getParameter("email").trim();
            String password = request.getParameter("password");

            Usuario usuario = usuarioDAO.validarLogin(email, password);

            if (usuario != null) {
            	// Dentro de if ("login".equals(accion)) -> if (usuario != null):
            	response.sendRedirect(request.getContextPath() + "/panel.jsp");
                
            } else {
                response.sendRedirect(request.getContextPath() + "/index.jsp?error=credenciales");
            }

        } else if ("registro".equals(accion)) {
            Usuario nuevo = new Usuario();
            nuevo.setNombre(request.getParameter("nombre").trim());
            nuevo.setApellido(request.getParameter("apellido").trim());
            nuevo.setEmail(request.getParameter("email").trim());
            nuevo.setPassword(request.getParameter("password"));

            boolean registrado = usuarioDAO.registrar(nuevo);

            if (registrado) {
                response.sendRedirect(request.getContextPath() + "/index.jsp?registro=ok");
            } else {
                response.sendRedirect(request.getContextPath() + "/index.jsp?error=registro");
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        if ("logout".equals(accion)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect(request.getContextPath() + "/index.jsp");
        }
    }
}