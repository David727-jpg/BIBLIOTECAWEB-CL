<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Model.Usuario" %>
<%@ page import="Model.Configuracion" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"ADMIN".equals(usuario.getTipo())) {
        response.sendRedirect("dashboard");
        return;
    }
    
    Configuracion config = (Configuracion) request.getAttribute("configuracion");
    String mensaje = (String) request.getAttribute("mensaje");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Configuración del Sistema - Biblioteca UDB</title>
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar">
        <h1>Configuración del Sistema</h1>
        <div class="navbar-menu">
            <a href="dashboard">Inicio</a>
            <a href="usuarios">Usuarios</a>
            <a href="ejemplares">Ejemplares</a>
            <a href="prestamos">Préstamos</a>
            <a href="logout">Salir</a>
        </div>
    </nav>
    
    <div class="container">
        <!-- Mensajes -->
        <% if (mensaje != null) { %>
            <div class="alert alert-success"><%= mensaje %></div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-error"><%= error %></div>
        <% } %>
        
        <!-- Valores actuales -->
        <% if (config != null) { %>
        <h3>Configuración Actual</h3>
        <div class="grid" style="margin-bottom: 2rem;">
            <div class="stat-card">
                <h3><%= config.getPrestamosMaximos() %></h3>
                <p>Préstamos Máximos</p>
            </div>
            
            <div class="stat-card">
                <h3>$<%= String.format("%.2f", config.getMoraDiaria()) %></h3>
                <p>Mora Diaria</p>
            </div>
            
            <div class="stat-card">
                <h3><%= config.getDiasPrestamo() %></h3>
                <p>Días de Préstamo</p>
            </div>
        </div>
        <% } %>
        
        <!-- Advertencia -->
        <div class="alert alert-warning">
            <strong>Importante:</strong> Los cambios se aplicarán inmediatamente a todos los nuevos préstamos. 
            Los préstamos existentes mantienen las reglas con las que fueron creados.
        </div>
        
        <!-- Formulario de configuración -->
        <div class="card">
            <h2>Parámetros del Sistema</h2>
            
            <form method="post" action="configuracion">
                <h4>Límite de Préstamos</h4>
                <div class="form-group">
                    <label>Número máximo de préstamos simultáneos (1-10)</label>
                    <input 
                        type="number" 
                        name="maxPrestamos" 
                        value="<%= config != null ? config.getPrestamosMaximos() : 3 %>"
                        min="1" 
                        max="10" 
                        required>
                    <small>Cantidad de ejemplares que un usuario puede tener prestados al mismo tiempo</small>
                </div>
                
                <hr style="margin: 2rem 0; border: 0; border-top: 1px solid #ddd;">
                
                <h4>Configuración de Mora</h4>
                <div class="form-group">
                    <label>Mora diaria por retraso (0-100)</label>
                    <input 
                        type="number" 
                        name="moraDiaria" 
                        value="<%= config != null ? config.getMoraDiaria() : 2.50 %>"
                        min="0" 
                        max="100" 
                        step="0.50" 
                        required>
                    <small>Monto en dólares que se cobra por cada día de retraso</small>
                </div>
                
                <hr style="margin: 2rem 0; border: 0; border-top: 1px solid #ddd;">
                
                <h4>Duración del Préstamo</h4>
                <div class="form-group">
                    <label>Días permitidos para cada préstamo (1-90)</label>
                    <input 
                        type="number" 
                        name="diasPrestamo" 
                        value="<%= config != null ? config.getDiasPrestamo() : 15 %>"
                        min="1" 
                        max="90" 
                        required>
                    <small>Número de días que el usuario tiene para devolver el ejemplar</small>
                </div>
                
                <button type="submit" class="btn" style="width: 100%; margin-top: 1rem;">
                    Guardar Configuración
                </button>
            </form>
        </div>
        
        <!-- Recomendaciones -->
        <div class="card">
            <h3>Recomendaciones</h3>
            <ul style="line-height: 2;">
                <li><strong>Préstamos Máximos:</strong> Se recomienda entre 3-5 ejemplares para uso académico</li>
                <li><strong>Mora Diaria:</strong> El rango típico es de $1.00 a $5.00 por día</li>
                <li><strong>Días de Préstamo:</strong> 15 días es el estándar para bibliotecas universitarias</li>
                <li>Considere los períodos académicos (exámenes, vacaciones) al configurar estos valores</li>
            </ul>
        </div>
        
        <!-- Ejemplos de cálculo -->
        <% if (config != null) { %>
        <div class="card">
            <h3>Ejemplos de Cálculo de Mora</h3>
            <div class="grid">
                <div style="background: #f8f9fa; padding: 1rem; border-radius: 4px;">
                    <h4 style="color: #007bff;">1 día de retraso</h4>
                    <p>Mora: <strong>$<%= String.format("%.2f", config.getMoraDiaria()) %></strong></p>
                </div>
                
                <div style="background: #f8f9fa; padding: 1rem; border-radius: 4px;">
                    <h4 style="color: #007bff;">5 días de retraso</h4>
                    <p>Mora: <strong>$<%= String.format("%.2f", config.getMoraDiaria() * 5) %></strong></p>
                </div>
                
                <div style="background: #f8f9fa; padding: 1rem; border-radius: 4px;">
                    <h4 style="color: #007bff;">10 días de retraso</h4>
                    <p>Mora: <strong>$<%= String.format("%.2f", config.getMoraDiaria() * 10) %></strong></p>
                </div>
            </div>
        </div>
        <% } %>
    </div>
</body>
</html>