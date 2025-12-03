

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Biblioteca UDB</title>
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <div class="login-container">
        <div class="login-card">
            <h2 class="text-center mb-2">Sistema de Biblioteca</h2>
            <p class="text-center" style="color: #666; margin-bottom: 2rem;">
                Universidad Don Bosco
            </p>
            
            <%-- Mostrar mensajes de error --%>
            <% 
                String error = (String) request.getAttribute("error");
                String mensaje = request.getParameter("mensaje");
                
                if (error != null) { 
            %>
                <div class="alert alert-error">
                    <%= error %>
                </div>
            <% } %>
            
            <% if (mensaje != null) { %>
                <div class="alert alert-success">
                    <%= mensaje %>
                </div>
            <% } %>
            
            <form method="post" action="login">
                <div class="form-group">
                    <label for="email">Correo Electrónico</label>
                    <input 
                        type="email" 
                        id="email" 
                        name="email" 
                        placeholder="correo@udb.edu" 
                        required>
                </div>
                
                <div class="form-group">
                    <label for="password">Contraseña</label>
                    <input 
                        type="password" 
                        id="password" 
                        name="password" 
                        placeholder="Ingrese su contraseña" 
                        required>
                </div>
                
                <button type="submit" class="btn" style="width: 100%;">
                    Iniciar Sesión
                </button>
            </form>
            
            <div style="margin-top: 1.5rem; padding-top: 1.5rem; border-top: 1px solid #ddd;">
                <p style="font-size: 0.85rem; color: #666; text-align: center;">
                    <strong>Usuarios de prueba:</strong><br>
                    Admin: admin@udb.edu / 1234<br>
                    Profesor: profesor@udb.edu / 1234<br>
                    Alumno: alumno@udb.edu / 1234
                </p>
            </div>
        </div>
    </div>
</body>
</html>