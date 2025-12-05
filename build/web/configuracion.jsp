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
    
    // Valores por defecto si config es null
    int maxPrestamos = (config != null) ? config.getPrestamosMaximos() : 3;
    double moraDiaria = (config != null) ? config.getMoraDiaria() : 2.50;
    int diasPrestamo = (config != null) ? config.getDiasPrestamo() : 15;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Configuración - Biblioteca UDB</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard">Biblioteca UDB</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item"><a class="nav-link" href="dashboard">Inicio</a></li>
                    <li class="nav-item"><a class="nav-link" href="usuarios">Usuarios</a></li>
                    <li class="nav-item"><a class="nav-link" href="ejemplares">Ejemplares</a></li>
                    <li class="nav-item"><a class="nav-link" href="prestamos">Préstamos</a></li>
                    <li class="nav-item"><a class="nav-link active" href="configuracion">Configuración</a></li>
                    <li class="nav-item"><a class="nav-link" href="logout">Salir</a></li>
                </ul>
            </div>
        </div>
    </nav>
    
    <div class="container mt-4">
        <h2 class="mb-4">Configuración del Sistema</h2>
        
        <% if (mensaje != null) { %>
            <div class="alert alert-success alert-dismissible fade show">
                <%= mensaje %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-danger alert-dismissible fade show">
                <%= error %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>
        
        <!-- Valores actuales -->
        <h4 class="mb-3">Configuración Actual</h4>
        <div class="row g-3 mb-4">
            <div class="col-md-4">
                <div class="card text-center">
                    <div class="card-body">
                        <h2 class="text-primary"><%= maxPrestamos %></h2>
                        <p class="card-text">Préstamos Máximos</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card text-center">
                    <div class="card-body">
                        <h2 class="text-success">$<%= String.format("%.2f", moraDiaria) %></h2>
                        <p class="card-text">Mora Diaria</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card text-center">
                    <div class="card-body">
                        <h2 class="text-info"><%= diasPrestamo %></h2>
                        <p class="card-text">Días de Préstamo</p>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Advertencia -->
        <div class="alert alert-warning">
            <strong>Importante:</strong> Los cambios se aplicarán a todos los nuevos préstamos.
        </div>
        
        <!-- Formulario -->
        <div class="card">
            <div class="card-body">
                <h5 class="card-title">Actualizar Parámetros</h5>
                
                <form method="post" action="configuracion">
                    <div class="row g-3">
                        <div class="col-md-4">
                            <label class="form-label">Préstamos Máximos (1-10)</label>
                            <input type="number" class="form-control" name="maxPrestamos" 
                                   value="<%= maxPrestamos %>" min="1" max="10" required>
                        </div>
                        
                        <div class="col-md-4">
                            <label class="form-label">Mora Diaria ($0.00-$100.00)</label>
                            <input type="number" class="form-control" name="moraDiaria" 
                                   value="<%= String.format("%.2f", moraDiaria) %>" 
                                   min="0" max="100" step="0.50" required>
                        </div>
                        
                        <div class="col-md-4">
                            <label class="form-label">Días de Préstamo (1-90)</label>
                            <input type="number" class="form-control" name="diasPrestamo" 
                                   value="<%= diasPrestamo %>" min="1" max="90" required>
                        </div>
                    </div>
                    
                    <button type="submit" class="btn btn-primary btn-lg w-100 mt-4">
                        Guardar Configuración
                    </button>
                </form>
            </div>
        </div>
        
        <!-- Ejemplos -->
        <div class="card mt-4 mb-4">
            <div class="card-body">
                <h5 class="card-title">Ejemplos de Cálculo de Mora</h5>
                <div class="row g-3">
                    <div class="col-md-4">
                        <div class="alert alert-info">
                            <h6>1 día de retraso</h6>
                            <p class="mb-0">Mora: <strong>$<%= String.format("%.2f", moraDiaria) %></strong></p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="alert alert-info">
                            <h6>5 días de retraso</h6>
                            <p class="mb-0">Mora: <strong>$<%= String.format("%.2f", moraDiaria * 5) %></strong></p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="alert alert-info">
                            <h6>10 días de retraso</h6>
                            <p class="mb-0">Mora: <strong>$<%= String.format("%.2f", moraDiaria * 10) %></strong></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Configuración del Sistema - Biblioteca UDB</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard">Biblioteca UDB</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item"><a class="nav-link" href="dashboard">Inicio</a></li>
                    <li class="nav-item"><a class="nav-link" href="usuarios">Usuarios</a></li>
                    <li class="nav-item"><a class="nav-link" href="ejemplares">Ejemplares</a></li>
                    <li class="nav-item"><a class="nav-link" href="prestamos">Préstamos</a></li>
                    <li class="nav-item"><a class="nav-link active" href="configuracion">Configuración</a></li>
                    <li class="nav-item"><a class="nav-link" href="logout">Salir</a></li>
                </ul>
            </div>
        </div>
    </nav>
    
    <div class="container mt-4">
        <h2 class="mb-4">Configuración del Sistema</h2>
        
        <% if (mensaje != null) { %>
            <div class="alert alert-success alert-dismissible fade show">
                <%= mensaje %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-danger alert-dismissible fade show">
                <%= error %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>
        
        <!-- Valores actuales -->
        <% if (config != null) { %>
        <h4 class="mb-3">Configuración Actual</h4>
        <div class="row g-3 mb-4">
            <div class="col-md-4">
                <div class="card text-center">
                    <div class="card-body">
                        <h2 class="text-primary"><%= config.getPrestamosMaximos() %></h2>
                        <p class="card-text">Préstamos Máximos</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card text-center">
                    <div class="card-body">
                        <h2 class="text-success">$<%= String.format("%.2f", config.getMoraDiaria()) %></h2>
                        <p class="card-text">Mora Diaria</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card text-center">
                    <div class="card-body">
                        <h2 class="text-info"><%= config.getDiasPrestamo() %></h2>
                        <p class="card-text">Días de Préstamo</p>
                    </div>
                </div>
            </div>
        </div>
        <% } %>
        
        <!-- Advertencia -->
        <div class="alert alert-warning">
            <strong>Importante:</strong> Los cambios se aplicarán inmediatamente a todos los nuevos préstamos.
        </div>
        
        <!-- Formulario -->
        <div class="card">
            <div class="card-body">
                <h5 class="card-title">Parámetros del Sistema</h5>
                
                <form method="post" action="configuracion">
                    <h6 class="mt-3">Límite de Préstamos</h6>
                    <div class="mb-3">
                        <label class="form-label">Número máximo de préstamos simultáneos</label>
                        <input type="number" class="form-control" name="maxPrestamos" 
                               value="<%= config != null ? config.getPrestamosMaximos() : 3 %>" 
                               min="1" max="10" required>
                        <div class="form-text">Rango permitido: 1-10</div>
                    </div>
                    
                    <hr>
                    
                    <h6>Configuración de Mora</h6>
                    <div class="mb-3">
                        <label class="form-label">Mora diaria por retraso</label>
                        <input type="number" class="form-control" name="moraDiaria" 
                               value="<%= config != null ? config.getMoraDiaria() : 2.50 %>" 
                               min="0" max="100" step="0.50" required>
                        <div class="form-text">Rango permitido: $0.00-$100.00</div>
                    </div>
                    
                    <hr>
                    
                    <h6>Duración del Préstamo</h6>
                    <div class="mb-3">
                        <label class="form-label">Días permitidos para cada préstamo</label>
                        <input type="number" class="form-control" name="diasPrestamo" 
                               value="<%= config != null ? config.getDiasPrestamo() : 15 %>" 
                               min="1" max="90" required>
                        <div class="form-text">Rango permitido: 1-90 días</div>
                    </div>
                    
                    <button type="submit" class="btn btn-primary btn-lg w-100">
                        Guardar Configuración
                    </button>
                </form>
            </div>
        </div>
        
        <!-- Recomendaciones -->
        <div class="card mt-4">
            <div class="card-body">
                <h5 class="card-title">Recomendaciones</h5>
                <ul>
                    <li><strong>Préstamos Máximos:</strong> Se recomienda entre 3-5 para uso académico</li>
                    <li><strong>Mora Diaria:</strong> El rango típico es de $1.00 a $5.00</li>
                    <li><strong>Días de Préstamo:</strong> 15 días es el estándar universitario</li>
                </ul>
            </div>
        </div>
        
        <!-- Ejemplos -->
        <% if (config != null) { %>
        <div class="card mt-4 mb-4">
            <div class="card-body">
                <h5 class="card-title">Ejemplos de Cálculo de Mora</h5>
                <div class="row g-3">
                    <div class="col-md-4">
                        <div class="alert alert-info">
                            <h6>1 día de retraso</h6>
                            <p class="mb-0">Mora: <strong>$<%= String.format("%.2f", config.getMoraDiaria()) %></strong></p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="alert alert-info">
                            <h6>5 días de retraso</h6>
                            <p class="mb-0">Mora: <strong>$<%= String.format("%.2f", config.getMoraDiaria() * 5) %></strong></p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="alert alert-info">
                            <h6>10 días de retraso</h6>
                            <p class="mb-0">Mora: <strong>$<%= String.format("%.2f", config.getMoraDiaria() * 10) %></strong></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <% } %>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>