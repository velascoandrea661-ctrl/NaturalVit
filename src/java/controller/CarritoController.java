/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import modelo.*;

@WebServlet("/CarritoController")
public class CarritoController extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        List<CarritoVO> carrito = (List<CarritoVO>) session.getAttribute("carrito");
        if (carrito == null) carrito = new ArrayList<>();

        String accion = request.getParameter("accion");

        if ("agregar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            int cant = Integer.parseInt(request.getParameter("cantidad"));
            
            // Lógica: Buscar si ya existe
            boolean existe = false;
            for (CarritoVO item : carrito) {
                if (item.getIdProducto() == id) {
                    item.setCantidad(item.getCantidad() + cant);
                    existe = true;
                    break;
                }
            }
            if (!existe) {
                // Aquí deberías consultar el producto por ID para obtener datos faltantes
                ProductoDAO pdao = new ProductoDAO();
                ProductoVO p = pdao.consultar(id);
                carrito.add(new CarritoVO(p.getIdProducto(), p.getNomProducto(), p.getPrecioProducto(), p.getImagenProducto(), cant));
            }
            session.setAttribute("carrito", carrito);
            response.sendRedirect("carrito/carrito.jsp");
        } else if ("vaciar".equals(accion)) {
            session.removeAttribute("carrito");
            response.sendRedirect("carrito/carrito.jsp");
        }
    }
}