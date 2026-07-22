<%-- 
    Document   : detalleProducto
    Created on : 17/07/2026, 1:21:46 p. m.
    Author     : Yoshelinn Cárdenas
--%>

<%@page import="modelo.ProductoVO, modelo.ProductoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%
    // 1. Validación de sesión
    if (session.getAttribute("cliente") == null) {
        response.sendRedirect("../principal.jsp");
        return;
    }

    // 2. Lógica directa con el DAO
    String idParam = request.getParameter("id");
    int id = Integer.parseInt(idParam);
    
    ProductoDAO pdao = new ProductoDAO();
    ProductoVO p = pdao.consultar(id);
%>
<html>
<head>
    <title>Detalle - <%= p.getNomProducto() %></title>
    <link rel="icon" type="image/png" href="../images/iconoNV.png"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <style>
        .product-img { border-radius: 15px; width: 100%; height: auto; }
        .quantity-input { width: 50px !important; text-align: center; border: 1px solid #ccc !important; border-radius: 5px !important; }
    </style>
</head>
<body>
    
    <nav class="green darken-3">
        <div class="nav-wrapper container">
            <a href="#" class="brand-logo">Natural Vit</a>
            <ul id="nav-mobile" class="right hide-on-med-and-down">
                <li><a href="/NaturalVit/inicio.jsp">Inicio</a></li>
                <li><a href="/NaturalVit/productos/productos.jsp">Productos</a></li>
                <li><a href="#">Sobre nosotros</a></li>
                <li><a href="#">Contenido de apoyo</a></li>
                <li><a href="#">Contáctanos</a></li>
                <li><a href="/NaturalVit/carrito/carrito.jsp"><i class="material-icons">shopping_cart</i></a></li>
            </ul>
        </div>
    </nav>
    
    <div class="container" style="margin-top: 40px;">
        <div class="card-panel" style="border-radius: 15px;">
            <div class="row">
                <!-- Columna Izquierda: Imagen -->
                <div class="col s12 m6">
                    <img src="../images/<%= p.getImagenProducto() %>" alt="<%= p.getNomProducto() %>" class="product-img">
                </div>

                <!-- Columna Derecha: Información -->
                <div class="col s12 m6">
                    <h3><%= p.getNomProducto() %></h3>
                    <p><%= p.getDescripProducto() %></p>
                    <h4 class="green-text" style="font-weight: bold;">COP <%= java.text.NumberFormat.getCurrencyInstance(new java.util.Locale("es", "CO")).format(p.getPrecioProducto()) %></h4>
                    <p><strong>Stock disponible:</strong> <%= p.getStockProducto() %></p>

                    <blockquote class="yellow lighten-4">
                        Antes de consumir este suplemento consulte con un profesional de la salud si presenta alguna condición médica.
                    </blockquote>

                    <!-- Selector de Cantidad -->
                    <div class="valign-wrapper" style="margin: 20px 0;">
                        <span style="margin-right: 15px;">Cantidad:</span>
                        <button class="btn-small grey lighten-2 black-text" onclick="actualizarCantidad(-1)">-</button>
                        <input type="number" id="cantidad" value="1" min="1" class="quantity-input" readonly>
                        <button class="btn-small grey lighten-2 black-text" onclick="actualizarCantidad(1)">+</button>
                    </div>

                    <!-- Botones de Acción (Modificados para invocar el Servlet) -->
                    <div style="margin-top: 20px;">
                        <form action="/NaturalVit/CarritoController" method="POST" id="formCarrito" style="display:inline;">
                            <input type="hidden" name="accion" value="agregar">
                            <input type="hidden" name="id" value="<%= p.getIdProducto() %>">
                            <input type="hidden" name="cantidad" id="cantidadInput" value="1">
                            <button type="button" class="btn green darken-3 waves-effect waves-light" onclick="prepararEnvio()">Agregar al carrito</button>
                        </form>
                        <a href="/NaturalVit/productos/productos.jsp" class="btn-flat waves-effect">Volver al catálogo</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Lógica del selector de cantidad
        function actualizarCantidad(cambio) {
            let input = document.getElementById('cantidad');
            let valor = parseInt(input.value) + cambio;
            if (valor >= 1) {
                input.value = valor;
            }
        }

        // Función que sincroniza la cantidad y envía al Servlet
        function prepararEnvio() {
            let cantVisible = document.getElementById('cantidad').value;
            document.getElementById('cantidadInput').value = cantVisible;
            document.getElementById('formCarrito').submit();
        }
    </script>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
</body>
</html>