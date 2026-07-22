/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import modelo.ClienteDAO;
import modelo.ClienteVO;

@WebServlet(name = "Acceso", urlPatterns = {"/Acceso"})
public class Acceso extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String correo = request.getParameter("correo");
        String pass = request.getParameter("password");
        
        ClienteDAO dao = new ClienteDAO();
        ClienteVO cliente = dao.validar(correo, pass);
        
        if (cliente != null) {
            // Si es correcto, guardamos el cliente en la sesión
            HttpSession session = request.getSession();
            session.setAttribute("cliente", cliente);
            response.sendRedirect("inicio.jsp");
        } else {
            // Si es incorrecto, regresamos con mensaje de error
            request.setAttribute("error", "Correo o contraseña incorrectos.");
            request.getRequestDispatcher("principal.jsp").forward(request, response);
        }
    }
}
