<%-- 
    Document   : inicio
    Created on : 17/07/2026, 11:09:58 a. m.
    Author     : Yoshelinn Cárdenas
--%>

<%@page import="modelo.ClienteVO"%>
<%
    // Verificación de sesión activa
    ClienteVO cliente = (ClienteVO) session.getAttribute("cliente");
    if (cliente == null) {
        response.sendRedirect("principal.jsp");
        return;
    }
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Inicio - Natural Vit</title>
    <link rel="icon" type="image/png" href="images/iconoNV.png"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
</head>
<body class="grey lighten-4">

    <!-- Barra de navegación -->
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

     <div class="parallax-container" style="height: 400px;">
    <div class="parallax">
        <img src="images/inicio.png" alt="Bienestar y Naturaleza">
    </div>
    <div class="container" style="padding-top: 150px;">
        <h1 class="white-text" style="text-shadow: 2px 2px 8px #000;">Natural Vit</h1>
        <h5 class="white-text" style="text-shadow: 2px 2px 8px #000;">Tu camino natural hacia la salud</h5>
    </div>
</div>
    
    <!-- Contenido principal -->
    <div class="container" style="margin-top: 40px;">
        <div class="card-panel">
           
            <h3 class="green-text text-darken-3">Bienvenid@, <%= cliente.getNombre() %> <%= cliente.getApellido() %></h3>
            
            <div class="row" style="margin-top: 30px;">
                
                <div class="col s12">
                    <p class="flow-text" style="text-align: justify;">
                        En Natural Vit mejoramos tu calidad de vida con productos naturales que apoyan tu bienestar físico y mental, 
                        fortalecen tu organismo y te ayudan a mantener un equilibrio saludable cada día.
                    </p>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
    <script>
    document.addEventListener('DOMContentLoaded', function() {
        var elems = document.querySelectorAll('.parallax');
        M.Parallax.init(elems);
    });
</script>
</body>
</html>
