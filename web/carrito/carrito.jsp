<%-- 
    Document   : carrito
    Created on : 18/07/2026, 5:42:41 p. m.
    Author     : Yoshelinn Cárdenas
--%>

<%@page import="modelo.CarritoVO, java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    List<CarritoVO> carrito = (List<CarritoVO>) session.getAttribute("carrito");
    double totalGeneral = 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Carrito de Compras - Natural Vit</title>
    <link rel="icon" type="image/png" href="../images/iconoNV.png"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <style>
        .card-panel { border-radius: 15px; padding: 30px; }
        .table-container { border-radius: 15px; overflow: hidden; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        .total-section { padding: 20px; font-size: 1.5rem; font-weight: bold; }
    </style>
</head>
<body class="grey lighten-4">

    <!-- Barra de Navegación -->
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
        <div class="card-panel z-depth-2">
            <h4 class="green-text text-darken-3" style="margin-bottom: 30px;">
                <i class="material-icons left">shopping_cart</i> Carrito de Compras
            </h4>

            <% if (carrito == null || carrito.isEmpty()) { %>
                <div class="center-align" style="padding: 40px;">
                    <i class="material-icons large grey-text text-lighten-1">remove_shopping_cart</i>
                    <h5>Tu carrito esta vacio</h5>
                    <a href="/NaturalVit/productos/productos.jsp" class="btn green darken-3 waves-effect waves-light" style="margin-top: 20px;">
                        Ver productos
                    </a>
                </div>
            <% } else { %>
                <div class="table-container">
                    <table class="striped highlight responsive-table white">
                        <thead>
                            <tr class="green lighten-5">
                                <th>Producto</th>
                                <th>Precio</th>
                                <th>Cantidad</th>
                                <th>Subtotal</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for(CarritoVO item : carrito) { totalGeneral += item.getSubtotal(); %>
                            <tr>
                                <td><%= item.getNomProducto() %></td>
                                <td>$<%= item.getPrecioFormateado() %></td>
                                <td><%= item.getCantidad() %></td>
                                <td>$<%= item.getSubtotalFormateado() %></td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>

                <div class="right-align total-section">
                    <p>Total a pagar: <span class="green-text">COP <%= java.text.NumberFormat.getCurrencyInstance(new java.util.Locale("es", "CO")).format(totalGeneral) %></span></p>
                </div>

                <div class="divider" style="margin: 20px 0;"></div>
                
               
                        <!-- Alerta para mostrar errores si el carrito está vacío o falta stock -->
                <% 
                    String errorCarrito = (String) request.getAttribute("errorCarrito");
                    if (errorCarrito != null) {
                %>
                    <div class="card-panel red lighten-4 red-text text-darken-4" style="border-radius: 8px; margin-bottom: 20px;">
                        <i class="material-icons left">error</i><%= errorCarrito %>
                    </div>
                <% 
                    } 
                %>
                
                <div class="row">
                    <div class="col s12 right-align">
                        <a href="/NaturalVit/productos/productos.jsp" class="btn-flat waves-effect">Seguir comprando</a>
                        <form action="/NaturalVit/CarritoController" method="POST" style="display:inline;">
                            <input type="hidden" name="accion" value="vaciar">
                            <button type="submit" class="btn red waves-effect waves-light">
                                <i class="material-icons left">delete</i> Vaciar
                            </button>
                        </form>
                        <form action="/NaturalVit/ConfirmarCompraController" method="POST" style="display:inline; margin-left: 5px;">
                             <button type="submit" class="btn green darken-3 waves-effect waves-light">
                                <i class="material-icons left">check</i> Confirmar compra
                             </button>
                        </form>
                    </div>
                </div>
            <% } %>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
</body>
</html>