<%-- 
    Document   : principal
    Created on : 17/07/2026, 10:57:13 a. m.
    Author     : Yoshelinn Cárdenas
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="icon" type="image/png" href="images/iconoNV.png"/>
    <title>Natural Vit - Inicio de Sesión</title>
    <!-- Importación de Materialize CSS -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/css/materialize.min.css">
    <style>
        body { background-color: #e8f5e9; } /* Fondo verde muy claro */
        .card { border-radius: 15px; }
    </style>
</head>
<body>

    <div class="container" style="margin-top: 50px;">
        <div class="row">
            <div class="col s12 m6 offset-m3">
                <div class="card white z-depth-3">
                    <div class="card-content">
                        <!-- Título principal -->
                        <h4 class="center-align green-text text-darken-3"><b>Natural Vit</b></h4>
                        
                        <!-- Imagen representativa de bienestar y nutrición -->
                        <div class="center-align" style="margin: 20px 0;">
                            <img src="images/bienestar.jpg" 
                                 alt="Nutrición Natural" 
                                 class="responsive-img circle" 
                                 style="width: 150px; height: 150px; border: 4px solid #2e7d32;">
                        </div>

                        <!-- Formulario de autenticación -->
                        <form action="Acceso" method="POST">
                            <div class="input-field">
                                <i class="material-icons prefix">email</i>
                                <input type="email" id="correo" name="correo" required>
                                <label for="correo">Correo electrónico</label>
                            </div>
                            <div class="input-field">
                                <i class="material-icons prefix">lock</i>
                                <input type="password" id="password" name="password" required>
                                <label for="password">Contraseña</label>
                            </div>
                            
                            <button type="submit" class="btn waves-effect waves-light green darken-3" style="width: 100%; border-radius: 20px;">
                                Ingresar
                            </button>
                        </form>
                        
                        <!-- Opciones adicionales -->
                        <div class="center-align" style="margin-top: 20px;">
                            <a href="#" class="green-text">Recuperar contraseña</a> 
                            <span class="grey-text"> | </span> 
                            <a href="#" class="green-text">Registrarse</a>
                        </div>
                    </div>
                </div>
                
                <!-- Manejo de mensajes de error desde el Servlet -->
                <% if (request.getAttribute("error") != null) { %>
                    <div class="card-panel red lighten-4 red-text text-darken-4 center-align">
                        <%= request.getAttribute("error") %>
                    </div>
                <% } %>
            </div>
        </div>
    </div>

    <!-- Scripts de Materialize -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/materialize/1.0.0/js/materialize.min.js"></script>
    <!-- Iconos de Materialize -->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
</body>
</html>
