<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Model.Ejemplar" %>
<%@ page import="java.util.List" %>
<%
    List<Ejemplar> ejemplares = (List<Ejemplar>) request.getAttribute("ejemplares");
    String mensaje = (String) request.getAttribute("mensaje");
    String criterio = request.getParameter("criterio");
    String valor = request.getParameter("valor");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Resultados de Búsqueda - Biblioteca UDB</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="index.html">
                <i class="fas fa-book"></i> Biblioteca UDB
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="index.html">
                            <i class="fas fa-home"></i> Inicio
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="index.html#catalogo">
                            <i class="fas fa-search"></i> Buscar
                        </a>
                    </li>
                </ul>
                <ul class="navbar-nav">
                    <li class="nav-item">
                        <a class="nav-link" href="login.jsp">
                            <i class="fas fa-sign-in-alt"></i> Iniciar Sesión
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="index.html">Inicio</a></li>
                <li class="breadcrumb-item active">Resultados de búsqueda</li>
            </ol>
        </nav>

        <h2 class="mb-4">
            <i class="fas fa-list"></i> Catálogo de Ejemplares
        </h2>

        <!-- Mensaje -->
        <% if (mensaje != null) { %>
            <div class="alert alert-info alert-dismissible fade show">
                <i class="fas fa-info-circle"></i> <%= mensaje %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>

        <!-- Filtro de búsqueda -->
        <div class="card mb-4">
            <div class="card-body">
                <form method="GET" action="catalogo-publico" class="row g-3">
                    <div class="col-md-3">
                        <label class="form-label fw-bold">Buscar por:</label>
                        <select name="criterio" class="form-select">
                            <option value="titulo" <%= "titulo".equals(criterio) ? "selected" : "" %>>Título</option>
                            <option value="autor" <%= "autor".equals(criterio) ? "selected" : "" %>>Autor</option>
                            <option value="tipo" <%= "tipo".equals(criterio) ? "selected" : "" %>>Tipo</option>
                        </select>
                    </div>
                    <div class="col-md-7">
                        <label class="form-label fw-bold">Término:</label>
                        <input type="text" class="form-control" name="valor" 
                               value="<%= valor != null ? valor : "" %>" 
                               placeholder="Ingrese término...">
                    </div>
                    <div class="col-md-2 d-flex align-items-end gap-2">
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-search"></i> Buscar
                        </button>
                    </div>
                </form>
                <div class="mt-3">
                    <a href="catalogo-publico?action=ver-todos" class="btn btn-outline-secondary btn-sm">
                        <i class="fas fa-list"></i> Ver todos
                    </a>
                    <a href="catalogo-publico?action=disponibles" class="btn btn-outline-success btn-sm">
                        <i class="fas fa-check-circle"></i> Solo disponibles
                    </a>
                    <a href="index.html" class="btn btn-outline-dark btn-sm">
                        <i class="fas fa-home"></i> Volver al inicio
                    </a>
                </div>
            </div>
        </div>

        <!-- Resultados -->
        <% if (ejemplares != null && !ejemplares.isEmpty()) { %>
            <div class="row">
                <% for (Ejemplar e : ejemplares) { %>
                    <div class="col-md-6 col-lg-4 mb-4">
                        <div class="card h-100 shadow-sm">
                            <div class="card-header bg-primary text-white">
                                <h5 class="card-title mb-0">
                                    <i class="fas fa-book"></i> <%= e.getTitulo() %>
                                </h5>
                            </div>
                            <div class="card-body">
                                <p class="mb-2">
                                    <strong>Tipo:</strong> 
                                    <span class="badge bg-secondary"><%= e.getTipo() %></span>
                                </p>
                                
                                <% if ("LIBRO".equals(e.getTipo()) && e.getAutor() != null && !e.getAutor().isEmpty()) { %>
                                    <p class="mb-2">
                                        <i class="fas fa-user text-primary"></i>
                                        <strong>Autor:</strong> <%= e.getAutor() %>
                                    </p>
                                    <% if (e.getEditorial() != null && !e.getEditorial().isEmpty()) { %>
                                        <p class="mb-2">
                                            <i class="fas fa-building text-primary"></i>
                                            <strong>Editorial:</strong> <%= e.getEditorial() %>
                                        </p>
                                    <% } %>
                                    <% if (e.getAnio() > 0) { %>
                                        <p class="mb-2">
                                            <i class="fas fa-calendar text-primary"></i>
                                            <strong>Año:</strong> <%= e.getAnio() %>
                                        </p>
                                    <% } %>
                                <% } else if ("CD".equals(e.getTipo()) && e.getArtista() != null && !e.getArtista().isEmpty()) { %>
                                    <p class="mb-2">
                                        <i class="fas fa-music text-info"></i>
                                        <strong>Artista:</strong> <%= e.getArtista() %>
                                    </p>
                                    <% if (e.getDuracion() != null && !e.getDuracion().isEmpty()) { %>
                                        <p class="mb-2">
                                            <i class="fas fa-clock text-info"></i>
                                            <strong>Duración:</strong> <%= e.getDuracion() %>
                                        </p>
                                    <% } %>
                                <% } else if ("REVISTA".equals(e.getTipo())) { %>
                                    <% if (e.getNumeroRevista() != null && !e.getNumeroRevista().isEmpty()) { %>
                                        <p class="mb-2">
                                            <i class="fas fa-hashtag text-success"></i>
                                            <strong>Número:</strong> <%= e.getNumeroRevista() %>
                                        </p>
                                    <% } %>
                                    <% if (e.getPeridiocidad() != null && !e.getPeridiocidad().isEmpty()) { %>
                                        <p class="mb-2">
                                            <i class="fas fa-calendar-alt text-success"></i>
                                            <strong>Periodicidad:</strong> <%= e.getPeridiocidad() %>
                                        </p>
                                    <% } %>
                                <% } else if ("TESIS".equals(e.getTipo())) { %>
                                    <% if (e.getUniversidad() != null && !e.getUniversidad().isEmpty()) { %>
                                        <p class="mb-2">
                                            <i class="fas fa-university text-warning"></i>
                                            <strong>Universidad:</strong> <%= e.getUniversidad() %>
                                        </p>
                                    <% } %>
                                    <% if (e.getCarrera() != null && !e.getCarrera().isEmpty()) { %>
                                        <p class="mb-2">
                                            <i class="fas fa-graduation-cap text-warning"></i>
                                            <strong>Carrera:</strong> <%= e.getCarrera() %>
                                        </p>
                                    <% } %>
                                <% } %>

                                <p class="mb-2">
                                    <i class="fas fa-map-marker-alt text-danger"></i>
                                    <strong>Ubicación:</strong> <%= e.getUbicacion() %>
                                </p>
                                
                                <hr>
                                
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <strong>Disponibles:</strong>
                                        <% if (e.getCantidadDisponible() > 0) { %>
                                            <span class="badge bg-success">
                                                <%= e.getCantidadDisponible() %> de <%= e.getCantidadTotal() %>
                                            </span>
                                        <% } else { %>
                                            <span class="badge bg-danger">No disponible</span>
                                        <% } %>
                                    </div>
                                </div>
                            </div>
                            <div class="card-footer text-center bg-light">
                                <small class="text-muted">
                                    <i class="fas fa-info-circle"></i>
                                    <a href="login.jsp" class="text-decoration-none">Inicia sesión</a> para solicitar préstamo
                                </small>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>
        <% } else { %>
            <div class="alert alert-warning text-center">
                <i class="fas fa-exclamation-triangle fa-3x mb-3"></i>
                <h4>No se encontraron ejemplares</h4>
                <p>No hay resultados para tu búsqueda. Intenta con otros términos.</p>
                <a href="index.html" class="btn btn-primary">
                    <i class="fas fa-home"></i> Volver al inicio
                </a>
            </div>
        <% } %>
    </div>

    <!-- Footer -->
    <footer class="bg-dark text-white py-4 mt-5">
        <div class="container text-center">
            <p class="mb-0">&copy; 2024 Biblioteca Universidad Don Bosco. Todos los derechos reservados.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>