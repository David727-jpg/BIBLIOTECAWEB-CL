<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Model.Usuario" %>
<%@ page import="Model.Ejemplar" %>
<%@ page import="java.util.List" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login");
        return;
    }
    
    List<Ejemplar> ejemplares = (List<Ejemplar>) request.getAttribute("ejemplares");
    Boolean esAdmin = (Boolean) request.getAttribute("esAdmin");
    String mensaje = (String) request.getAttribute("mensaje");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Catálogo de Ejemplares - Biblioteca UDB</title>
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
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="dashboard">Inicio</a>
                    </li>
                    <% if ("ADMIN".equals(usuario.getTipo())) { %>
                        <li class="nav-item">
                            <a class="nav-link" href="usuarios">Usuarios</a>
                        </li>
                    <% } %>
                    <li class="nav-item">
                        <a class="nav-link active" href="ejemplares">Ejemplares</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="prestamos">Préstamos</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="logout">Salir</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    
    <div class="container mt-4">
        <h2 class="mb-4">Catálogo de Ejemplares</h2>
        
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
        
        <!-- Búsqueda -->
        <div class="card mb-4">
            <div class="card-body">
                <form method="get" action="ejemplares" class="row g-3">
                    <input type="hidden" name="action" value="buscar">
                    <div class="col-md-3">
                        <label class="form-label">Buscar por</label>
                        <select name="criterio" class="form-select">
                            <option value="titulo">Título</option>
                            <option value="autor">Autor</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Término de búsqueda</label>
                        <input type="text" class="form-control" name="valor" placeholder="Ingrese término...">
                    </div>
                    <div class="col-md-3 d-flex align-items-end gap-2">
                        <button type="submit" class="btn btn-primary">Buscar</button>
                        <a href="ejemplares" class="btn btn-secondary">Limpiar</a>
                    </div>
                </form>
            </div>
        </div>
        
        <!-- Botones de acción -->
        <div class="mb-3">
            <% if (esAdmin != null && esAdmin) { %>
                <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalNuevo">
                    Nuevo Ejemplar
                </button>
            <% } %>
            <a href="ejemplares?action=disponibles" class="btn btn-success">Ver Disponibles</a>
        </div>
        
        <!-- Tabla de ejemplares -->
        <div class="card">
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th>
                                <th>Título</th>
                                <th>Tipo</th>
                                <th>Autor/Info</th>
                                <th>Ubicación</th>
                                <th>Disponible</th>
                                <th>Total</th>
                                <% if (esAdmin != null && esAdmin) { %>
                                <th>Acciones</th>
                                <% } %>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (ejemplares != null && !ejemplares.isEmpty()) {
                                for (Ejemplar e : ejemplares) { %>
                                    <tr>
                                        <td><%= e.getId() %></td>
                                        <td><%= e.getTitulo() %></td>
                                        <td><span class="badge bg-secondary"><%= e.getTipo() %></span></td>
                                        <td>
                                            <% if ("LIBRO".equals(e.getTipo()) && e.getAutor() != null) { %>
                                                <%= e.getAutor() %>
                                            <% } else if ("CD".equals(e.getTipo()) && e.getArtista() != null) { %>
                                                <%= e.getArtista() %>
                                            <% } else { %>
                                                -
                                            <% } %>
                                        </td>
                                        <td><%= e.getUbicacion() %></td>
                                        <td>
                                            <% if (e.getCantidadDisponible() > 0) { %>
                                                <span class="badge bg-success"><%= e.getCantidadDisponible() %></span>
                                            <% } else { %>
                                                <span class="badge bg-danger">0</span>
                                            <% } %>
                                        </td>
                                        <td><%= e.getCantidadTotal() %></td>
                                        <% if (esAdmin != null && esAdmin) { %>
                                        <td>
                                            <button type="button" class="btn btn-sm btn-warning" 
                                                    onclick="editarCantidades(<%= e.getId() %>, <%= e.getCantidadTotal() %>, <%= e.getCantidadDisponible() %>)">
                                                Editar
                                            </button>
                                        </td>
                                        <% } %>
                                    </tr>
                            <%  }
                            } else { %>
                                <tr>
                                    <td colspan="8" class="text-center">No se encontraron ejemplares</td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Modal Nuevo Ejemplar -->
    <% if (esAdmin != null && esAdmin) { %>
    <div class="modal fade" id="modalNuevo" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Nuevo Ejemplar</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form method="post" action="ejemplares">
                    <div class="modal-body">
                        <input type="hidden" name="action" value="crear">
                        
                        <div class="row g-3">
                            <div class="col-12">
                                <label class="form-label">Título</label>
                                <input type="text" class="form-control" name="titulo" required>
                            </div>
                            
                            <div class="col-md-4">
                                <label class="form-label">Tipo</label>
                                <select class="form-select" name="tipo" id="tipoEjemplar" required onchange="mostrarCampos()">
                                    <option value="">Seleccione...</option>
                                    <option value="LIBRO">Libro</option>
                                    <option value="REVISTA">Revista</option>
                                    <option value="CD">CD</option>
                                    <option value="TESIS">Tesis</option>
                                </select>
                            </div>
                            
                            <div class="col-md-4">
                                <label class="form-label">Ubicación</label>
                                <input type="text" class="form-control" name="ubicacion" required>
                            </div>
                            
                            <div class="col-md-2">
                                <label class="form-label">Total</label>
                                <input type="number" class="form-control" name="cantidadTotal" value="1" min="1" required>
                            </div>
                            
                            <div class="col-md-2">
                                <label class="form-label">Disponible</label>
                                <input type="number" class="form-control" name="cantidadDisponible" value="1" min="0" required>
                            </div>
                        </div>
                        
                        <!-- Campos específicos para LIBRO -->
                        <div id="camposLibro" style="display: none;" class="mt-3">
                            <h6>Información del Libro</h6>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label">Autor</label>
                                    <input type="text" class="form-control" name="autor">
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Editorial</label>
                                    <input type="text" class="form-control" name="editorial">
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">ISBN</label>
                                    <input type="text" class="form-control" name="isbn">
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Año</label>
                                    <input type="number" class="form-control" name="anio" min="1900" max="2100">
                                </div>
                            </div>
                        </div>
                        
                        <!-- Campos para REVISTA -->
                        <div id="camposRevista" style="display: none;" class="mt-3">
                            <h6>Información de la Revista</h6>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label">Número</label>
                                    <input type="text" class="form-control" name="numeroRevista">
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Periodicidad</label>
                                    <input type="text" class="form-control" name="periodicidad">
                                </div>
                            </div>
                        </div>
                        
                        <!-- Campos para CD -->
                        <div id="camposCD" style="display: none;" class="mt-3">
                            <h6>Información del CD</h6>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label">Artista</label>
                                    <input type="text" class="form-control" name="artista">
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Duración</label>
                                    <input type="text" class="form-control" name="duracion">
                                </div>
                            </div>
                        </div>
                        
                        <!-- Campos para TESIS -->
                        <div id="camposTesis" style="display: none;" class="mt-3">
                            <h6>Información de la Tesis</h6>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label">Universidad</label>
                                    <input type="text" class="form-control" name="universidad">
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Carrera</label>
                                    <input type="text" class="form-control" name="carrera">
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-primary">Agregar Ejemplar</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    
    <!-- Modal Editar Cantidades -->
    <div class="modal fade" id="modalEditar" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Actualizar Cantidades</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form method="post" action="ejemplares">
                    <div class="modal-body">
                        <input type="hidden" name="action" value="actualizar">
                        <input type="hidden" name="id" id="editId">
                        
                        <div class="mb-3">
                            <label class="form-label">Cantidad Total</label>
                            <input type="number" class="form-control" name="cantidadTotal" id="editTotal" min="1" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Cantidad Disponible</label>
                            <input type="number" class="form-control" name="cantidadDisponible" id="editDisponible" min="0" required>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-primary">Guardar Cambios</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <% } %>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function mostrarCampos() {
            var tipo = document.getElementById('tipoEjemplar').value;
            
            document.getElementById('camposLibro').style.display = 'none';
            document.getElementById('camposRevista').style.display = 'none';
            document.getElementById('camposCD').style.display = 'none';
            document.getElementById('camposTesis').style.display = 'none';
            
            if (tipo === 'LIBRO') {
                document.getElementById('camposLibro').style.display = 'block';
            } else if (tipo === 'REVISTA') {
                document.getElementById('camposRevista').style.display = 'block';
            } else if (tipo === 'CD') {
                document.getElementById('camposCD').style.display = 'block';
            } else if (tipo === 'TESIS') {
                document.getElementById('camposTesis').style.display = 'block';
            }
        }
        
        function editarCantidades(id, total, disponible) {
            document.getElementById('editId').value = id;
            document.getElementById('editTotal').value = total;
            document.getElementById('editDisponible').value = disponible;
            
            var modal = new bootstrap.Modal(document.getElementById('modalEditar'));
            modal.show();
        }
    </script>
</body>
</html>