/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import modelo.*;

@WebServlet("/ConfirmarCompraController")
public class ConfirmarCompraController extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        // Obtener el cliente autenticado desde la sesión
        ClienteVO cliente = (ClienteVO) session.getAttribute("cliente");
        if (cliente == null) {
            response.sendRedirect("../login.jsp"); // Redirigir si no hay sesión activa
            return;
        }

        // Obtener los productos almacenados en el carrito de la sesión
        List<CarritoVO> carrito = (List<CarritoVO>) session.getAttribute("carrito");

        // Validar si el carrito está vacío o nulo
        if (carrito == null || carrito.isEmpty()) {
            request.setAttribute("errorCarrito", "No existen productos para confirmar la compra.");
            request.getRequestDispatcher("carrito/carrito.jsp").forward(request, response);
            return;
        }

        CompraDAO dao = new CompraDAO();
        try {
            // Ejecutar la transacción de compra
            boolean exito = dao.registrarCompra(cliente, carrito);

            if (exito) {
                // Calcular total pagado y cantidad total de productos para la vista de éxito
                double totalPagado = 0;
                int totalCantidadProductos = 0;
                for (CarritoVO item : carrito) {
                    totalPagado += item.getSubtotal();
                    totalCantidadProductos += item.getCantidad();
                }

                // Guardar datos necesarios en la sesión o request para mostrarlos en compraExitosa.jsp
                session.setAttribute("totalPagadoCompra", totalPagado);
                session.setAttribute("totalCantidadCompra", totalCantidadProductos);
                java.sql.Date fechaActual = new java.sql.Date(System.currentTimeMillis());
                session.setAttribute("fechaCompraExitoso", fechaActual);

                // Vaciar completamente el carrito almacenado en la sesión
                session.removeAttribute("carrito");

                // Redirigir a la página de compra exitosa manteniendo la sesión del cliente
                response.sendRedirect("compra/compraExitosa.jsp");
            }
        } catch (SQLException e) {
            // Capturar el error de stock insuficiente u otro error de base de datos
            request.setAttribute("errorCarrito", e.getMessage());
            request.getRequestDispatcher("carrito/carrito.jsp").forward(request, response);
        }
    }
}