<%-- 
    Document   : compraExitosa.jsp
    Created on : 21/07/2026, 3:43:04 p. m.
    Author     : Yoshelinn Cárdenas
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.ClienteVO"%>
<%@page import="java.util.Date"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>NaturalVit - Compra Exitosa</title>
        <link rel="icon" type="image/png" href="../images/iconoNV.png"/>
        <!-- Importar Google Icon Font -->
        <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
        <!-- Importar Materialize CSS -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
        <style>
            /* Eliminar márgenes y rellenos por defecto del navegador */
            html, body {
                margin: 0;
                padding: 0;
                background-color: #f4f9f4;
                display: flex;
                min-height: 100vh;
                flex-direction: column;
            }
            main {
                flex: 1 0 auto;
            }
            /* Asegurar que la barra de navegación toque los bordes superiores y tenga la altura correcta */
            nav {
                width: 100%;
                background-color: #2e7d32 !important;
                box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            }
            .nav-wrapper {
                background-color: #2e7d32 !important;
                width: 100%;
                padding: 0 20px;
            }
            .card-panel-custom {
                border-radius: 15px;
                box-shadow: 0 8px 20px rgba(0,0,0,0.1);
                background-color: #ffffff;
                padding: 30px;
            }
            .btn-green {
                background-color: #2e7d32;
            }
            .btn-green:hover {
                background-color: #1b5e20;
            }
        </style>
    </head>
    <body>

        <%
            // Obtener cliente y datos de la compra desde la sesión
            ClienteVO cliente = (ClienteVO) session.getAttribute("cliente");
            Double totalPagado = (Double) session.getAttribute("totalPagadoCompra");
            Integer totalCantidad = (Integer) session.getAttribute("totalCantidadCompra");
            Date fechaCompra = (Date) session.getAttribute("fechaCompraExitoso");

            if (cliente == null) {
                response.sendRedirect("../login.jsp");
                return;
            }
        %>

        <!-- Barra de navegación superior -->
        <nav>
            <div class="nav-wrapper container">
                <a href="../inicio.jsp" class="brand-logo">NaturalVit</a>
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

        <main class="container" style="margin-top: 40px; margin-bottom: 40px;">
            <div class="row">
                <div class="col s12 m8 offset-m2">
                    <div class="card-panel card-panel-custom center-align">
                        
                        <!-- Icono / Imagen representativa de compra exitosa -->
                        <div style="margin-bottom: 20px;">
                            <i class="material-icons" style="font-size: 80px; color: #2e7d32;">check_circle</i>
                        </div>

                        <h4 class="green-text text-darken-3" style="font-weight: bold;">¡Gracias por tu compra!</h4>
                        <p class="flow-text grey-text text-darken-2" style="font-size: 1.2rem;">Tu pedido ha sido registrado correctamente.</p>
                        
                        <div class="divider" style="margin: 25px 0;"></div>

                        <!-- Detalles del resumen de compra -->
                        <div class="left-align" style="background-color: #f9fbe7; padding: 20px; border-radius: 10px; margin-bottom: 25px;">
                            <p><strong><i class="material-icons tiny">person</i> Cliente:</strong> <%= cliente.getNombre() %> <%= cliente.getApellido() %></p>
                            <p><strong><i class="material-icons tiny">event</i> Fecha de la compra:</strong> <%= fechaCompra != null ? fechaCompra.toString() : "-" %></p>
                            <p><strong><i class="material-icons tiny">shopping_basket</i> Cantidad total de productos:</strong> <%= totalCantidad != null ? totalCantidad : 0 %></p>
                            <p><strong><i class="material-icons tiny">attach_money</i> Total pagado:</strong> COP <%= totalPagado != null ? java.text.NumberFormat.getCurrencyInstance(new java.util.Locale("es", "CO")).format(totalPagado) : "$ 0,00" %></p>
                        </div>

                        <!-- Botones de navegación -->
                        <div class="row">
                            <div class="col s12 m6" style="margin-bottom: 10px;">
                                <a href="../productos/productos.jsp" class="btn waves-effect waves-light btn-green w-100" style="width: 100%;">
                                    <i class="material-icons left">store</i>Continuar comprando
                                </a>
                            </div>
                            <div class="col s12 m6">
                                <a href="../inicio.jsp" class="btn waves-effect waves-light green lighten-1" style="width: 100%;">
                                    <i class="material-icons left">home</i>Ir al inicio
                                </a>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </main>

        <!-- Materialize JS -->
        <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
    </body>
</html>