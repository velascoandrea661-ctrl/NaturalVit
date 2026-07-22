<%-- 
    Document   : productos
    Created on : 17/07/2026, 1:19:57 p. m.
    Author     : Yoshelinn Cárdenas
--%>

<%@page import="modelo.ProductoVO, modelo.ProductoDAO, java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%
    // Validación de seguridad: Se mantiene la lógica original
    if (session.getAttribute("cliente") == null) {
        response.sendRedirect("../principal.jsp");
        return;
    }
%>
<html>
<head>
    <title>Catálogo - Natural Vit</title>
    <link rel="icon" type="image/png" href="../images/iconoNV.png"/>
    <!-- Materialize CSS -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <style>
        /* Ajuste para que las tarjetas tengan altura uniforme y se vean modernas */
        .card { border-radius: 15px; }
        .card .card-image img { border-radius: 15px 15px 0 0; height: 200px; object-fit: cover; }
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
    
    <div class="container" style="padding-top: 30px;">
        <h3 class="center-align" style="margin-bottom: 40px;">Nuestro Catálogo</h3>
        <div class="row">
            <%
                ProductoDAO pdao = new ProductoDAO();
                List<ProductoVO> lista = pdao.listar();
                for(ProductoVO p : lista) {
            %>
            <!-- Diseño Responsive: s12 (1 col móvil), m6 (2 col tablet), l4 (3 col escritorio) -->
            <div class="col s12 m6 l4">
                <div class="card hoverable"> <!-- "hoverable" da el efecto de sombra al pasar el mouse -->
                    <div class="card-image">
                        <!-- Se usa imagenProducto para mostrar la foto -->
                        <img src="../images/<%= p.getImagenProducto() %>" alt="<%= p.getNomProducto() %>">
                    </div>
                    <div class="card-content">
                        <span class="card-title truncate"><%= p.getNomProducto() %></span>
                        <p class="truncate"><%= p.getDescripProducto() %></p>
                        <!-- Precio formateado con separadores de miles -->
                        <h5 class="green-text" style="font-weight: bold;">COP <%= java.text.NumberFormat.getCurrencyInstance(new java.util.Locale("es", "CO")).format(p.getPrecioProducto()) %></h5>
                    </div>
                    <div class="card-action">
                        <a href="detalleProducto.jsp?id=<%= p.getIdProducto() %>" class="btn waves-effect waves-light green darken-3">Ver detalle</a>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
    </div>
    
    <!-- Script de Materialize para componentes JS -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
</body>
</html>