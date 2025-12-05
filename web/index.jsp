<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Model.Ejemplar" %>
<%@ page import="java.util.List" %>
<%
    // Obtener ejemplares si hay búsqueda
    List<Ejemplar> ejemplares = (List<Ejemplar>) request.getAttribute("ejemplares");
    String termino = request.getParameter("buscar");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Biblioteca UDB - Catálogo Público</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 80px 0;
            margin-bottom: 40px;
        }
        .search-box {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.2);
            margin-top: 30px;
        }
        .ejemplar-card {
            transition: transform 0.2s;
            margin-bottom: 20px;
        }
        .ejemplar-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .feature-icon {
            font-size: 3rem;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                <strong> Biblioteca UDB</strong>
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="#catalogo">Catálogo</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#servicios">Servicios</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link btn btn-primary text-white ms-2 px-4" href="login">
                            Iniciar Sesión
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    
    <!-- Hero Section -->
    <section class="hero-section text-center">
        <div class="container">
            <h1 class="display-4 fw-bold mb-3">Bienvenido a la Biblioteca UDB</h1>
            <p class="lead mb-4">Explora nuestro catálogo de libros, revistas, CDs y más</p>
            
            <!-- Buscador -->
            <div class="row justify-content-center">
                <div class="col-md-8">
                    <div class="search-box">
                        <form method="get" action="catalogo-publico">
                            <div class="input-group input-group-lg">
                                <input type="text" class="form-control" name="buscar" 
                                       placeholder="Buscar por título, autor o tema..." 
                                       value="<%= termino != null ? termino : "" %>">
                                <button class="btn btn-primary btn-lg" type="submit">
                                     Buscar
                                </button>
                            </div>
                        </form>
                        <small class="text-muted d-block mt-2">
                            * Para realizar préstamos, <a href="login">inicia sesión aquí</a>
                        </small>
                    </div>
                </div>
            </div>
        </div>
    </section>
    
    <!-- Resultados de búsqueda -->
    <% if (ejemplares != null && !ejemplares.isEmpty()) { %>
    <section id="catalogo" class="py-5">
        <div class="container">
            <h2 class="mb-4">Resultados de búsqueda: "<%= termino %>"</h2>
            <p class="text-muted mb-4">Se encontraron <%= ejemplares.size() %> resultados</p>
            
            <div class="row">
                <% for (Ejemplar e : ejemplares) { %>
                    <div class="col-md-4">
                        <div class="card ejemplar-card h-100">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-start mb-3">
                                    <h5 class="card-title"><%= e.getTitulo() %></h5>
                                    <span class="badge bg-secondary"><%= e.getTipo() %></span>
                                </div>
                                
                                <% if ("LIBRO".equals(e.getTipo()) && e.getAutor() != null) { %>
                                    <p class="card-text">
                                        <strong>Autor:</strong> <%= e.getAutor() %><br>
                                        <% if (e.getEditorial() != null) { %>
                                            <strong>Editorial:</strong> <%= e.getEditorial() %><br>
                                        <% } %>
                                    </p>
                                <% } else if ("CD".equals(e.getTipo()) && e.getArtista() != null) { %>
                                    <p class="card-text">
                                        <strong>Artista:</strong> <%= e.getArtista() %>
                                    </p>
                                <% } %>
                                
                                <p class="card-text">
                                    <small class="text-muted">
                                        <strong>Ubicación:</strong> <%= e.getUbicacion() %>
                                    </small>
                                </p>
                                
                                <div class="d-flex justify-content-between align-items-center mt-3">
                                    <% if (e.getCantidadDisponible() > 0) { %>
                                        <span class="badge bg-success">
                                             Disponible (<%= e.getCantidadDisponible() %>)
                                        </span>
                                    <% } else { %>
                                        <span class="badge bg-danger"> No disponible</span>
                                    <% } %>
                                    
                                    <a href="login" class="btn btn-sm btn-primary">
                                        Solicitar Préstamo
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>
        </div>
    </section>
    <% } else if (termino != null) { %>
    <section class="py-5">
        <div class="container text-center">
            <h3>No se encontraron resultados para "<%= termino %>"</h3>
            <p class="text-muted">Intenta con otros términos de búsqueda</p>
        </div>
    </section>
    <% } %>
    
    <!-- Servicios -->
    <section id="servicios" class="py-5 bg-light">
        <div class="container">
            <h2 class="text-center mb-5">Nuestros Servicios</h2>
            
            <div class="row">
                <div class="col-md-4 text-center mb-4">
                    <div class="feature-icon"></div>
                    <h4>Amplio Catálogo</h4>
                    <p class="text-muted">
                        Miles de libros, revistas, CDs y tesis disponibles para préstamo
                    </p>
                </div>
                
                <div class="col-md-4 text-center mb-4">
                    <div class="feature-icon"></div>
                    <h4>Búsqueda Fácil</h4>
                    <p class="text-muted">
                        Sistema de búsqueda rápida por título, autor o tema
                    </p>
                </div>
                
                <div class="col-md-4 text-center mb-4">
                    <div class="feature-icon"></div>
                    <h4>Préstamos 24/7</h4>
                    <p class="text-muted">
                        Sistema de gestión de préstamos disponible en línea
                    </p>
                </div>
            </div>
            
            <div class="text-center mt-5">
                <a href="login" class="btn btn-primary btn-lg">
                    Iniciar Sesión para Solicitar Préstamos
                </a>
            </div>
        </div>
    </section>
    
    <!-- Footer -->
    <footer class="bg-dark text-white py-4 mt-5">
        <div class="container text-center">
            <p class="mb-0">© 2024 Universidad Don Bosco - Sistema de Biblioteca</p>
            <small class="text-muted">Desarrollado para la gestión eficiente de recursos bibliográficos</small>
        </div>
    </footer>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>