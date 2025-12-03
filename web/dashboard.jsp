<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Model.Usuario" %>
<%@ page import="Model.Prestamo" %>
<%@ page import="java.util.List" %>
<%
    // Verificar sesión
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login");
        return;
    }
    String tipoUsuario = usuario.getTipo();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Sistema Biblioteca UDB</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f7fa;
        }
        
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .navbar h1 {
            font-size: 24px;
        }
        
        .navbar-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .btn-logout {
            background: rgba(255,255,255,0.2);
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s;
        }
        
        .btn-logout:hover {
            background: rgba(255,255,255,0.3);
        }
        
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        .welcome-section {
            background: white;
            padding: 30px;
            border-radius: 12px;
            margin-bottom: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        
        .welcome-section h2 {
            color: #333;
            margin-bottom: 10px;
        }
        
        .welcome-section p {
            color: #666;
            font-size: 14px;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .stat-icon {
            font-size: 40px;
            width: 70px;
            height: 70px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 12px;
        }
        
        .stat-icon.blue { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .stat-icon.green { background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%); }
        .stat-icon.orange { background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); }
        .stat-icon.purple { background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); }
        
        .stat-content h3 {
            font-size: 32px;
            color: #333;
            margin-bottom: 5px;
        }
        
        .stat-content p {
            color: #666;
            font-size: 14px;
        }
        
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
        }
        
        .menu-card {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
            cursor: pointer;
            text-decoration: none;
            color: inherit;
            display: block;
        }
        
        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        
        .menu-card .icon {
            font-size: 50px;
            margin-bottom: 15px;
        }
        
        .menu-card h3 {
            color: #333;
            margin-bottom: 10px;
            font-size: 20px;
        }
        
        .menu-card p {
            color: #666;
            font-size: 14px;
        }
        
        .badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            margin-left: 10px;
        }
        
        .badge-admin { background: #667eea; color: white; }
        .badge-profesor { background: #38ef7d; color: white; }
        .badge-alumno { background: #4facfe; color: white; }
    </style>
</head>
<body>
    <nav class="navbar">
        <h1>Sistema de Biblioteca UDB</h1>
        <div class="navbar-right">
            <div class="user-info">
                <span> <%= usuario.getNombre() %></span>
                <span class="badge badge-<%= tipoUsuario.toLowerCase() %>">
                    <%= tipoUsuario %>
                </span>
            </div>
            <a href="logout" class="btn-logout">Cerrar Sesión</a>
        </div>
    </nav>
    
    <div class="container">
        <div class="welcome-section">
            <h2>Bienvenido, <%= usuario.getNombre() %>! </h2>
            <p>Panel de control del sistema de biblioteca</p>
        </div>
        
        <%-- Estadísticas para ADMINISTRADOR --%>
        <% if ("ADMIN".equals(tipoUsuario)) { 
            Integer totalPrestamosActivos = (Integer) request.getAttribute("totalPrestamosActivos");
            Integer totalEjemplaresDisponibles = (Integer) request.getAttribute("totalEjemplaresDisponibles");
            Integer totalUsuarios = (Integer) request.getAttribute("totalUsuarios");
        %>
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon blue"></div>
                    <div class="stat-content">
                        <h3><%= totalPrestamosActivos != null ? totalPrestamosActivos : 0 %></h3>
                        <p>Préstamos Activos</p>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon green"></div>
                    <div class="stat-content">
                        <h3><%= totalEjemplaresDisponibles != null ? totalEjemplaresDisponibles : 0 %></h3>
                        <p>Ejemplares Disponibles</p>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon purple"></div>
                    <div class="stat-content">
                        <h3><%= totalUsuarios != null ? totalUsuarios : 0 %></h3>
                        <p>Usuarios Registrados</p>
                    </div>
                </div>
            </div>
        <% } else { 
            // Estadísticas para PROFESOR/ALUMNO
            Long misPrestamosActivos = (Long) request.getAttribute("misPrestamosActivos");
            Integer totalEjemplaresDisponibles = (Integer) request.getAttribute("totalEjemplaresDisponibles");
            Double moraPendiente = usuario.getMora();
        %>
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon blue"></div>
                    <div class="stat-content">
                        <h3><%= misPrestamosActivos != null ? misPrestamosActivos : 0 %></h3>
                        <p>Mis Préstamos Activos</p>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon green"></div>
                    <div class="stat-content">
                        <h3><%= totalEjemplaresDisponibles != null ? totalEjemplaresDisponibles : 0 %></h3>
                        <p>Ejemplares Disponibles</p>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon orange"></div>
                    <div class="stat-content">
                        <h3>$<%= String.format("%.2f", moraPendiente) %></h3>
                        <p>Mora Pendiente</p>
                    </div>
                </div>
            </div>
        <% } %>
        
        <%-- Menú de opciones --%>
        <div class="menu-grid">
            <% if ("ADMIN".equals(tipoUsuario)) { %>
                <a href="usuarios" class="menu-card">
                    <div class="icon"></div>
                    <h3>Gestionar Usuarios</h3>
                    <p>Crear, editar y administrar usuarios del sistema</p>
                </a>
                
                <a href="ejemplares" class="menu-card">
                    <div class="icon"></div>
                    <h3>Gestionar Ejemplares</h3>
                    <p>Agregar y administrar libros, revistas, CDs y tesis</p>
                </a>
                
                <a href="prestamos" class="menu-card">
                    <div class="icon"></div>
                    <h3>Gestionar Préstamos</h3>
                    <p>Ver y administrar todos los préstamos del sistema</p>
                </a>
                
                <a href="configuracion" class="menu-card">
                    <div class="icon"></div>
                    <h3>Configuración</h3>
                    <p>Ajustar parámetros del sistema</p>
                </a>
            <% } else { %>
                <a href="ejemplares?action=disponibles" class="menu-card">
                    <div class="icon"></div>
                    <h3>Buscar Ejemplares</h3>
                    <p>Consultar ejemplares disponibles</p>
                </a>
                
                <a href="prestamos?action=mis-prestamos" class="menu-card">
                    <div class="icon"></div>
                    <h3>Mis Préstamos</h3>
                    <p>Ver historial de préstamos</p>
                </a>
                
                <% if ("PROFESOR".equals(tipoUsuario)) { %>
                <a href="prestamos?action=nuevo" class="menu-card">
                    <div class="icon"></div>
                    <h3>Nuevo Préstamo</h3>
                    <p>Solicitar préstamo de ejemplar</p>
                </a>
                <% } %>
            <% } %>
        </div>
    </div>
</body>
</html>