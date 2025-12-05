<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Model.Usuario" %>
<%@ page import="java.util.List" %>
<%
    Usuario usuarioActual = (Usuario) session.getAttribute("usuario");
    if (usuarioActual == null || !"ADMIN".equals(usuarioActual.getTipo())) {
        response.sendRedirect("dashboard");
        return;
    }
    
    List<Usuario> usuarios = (List<Usuario>) request.getAttribute("usuarios");
    String mensaje = (String) request.getAttribute("mensaje");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestión de Usuarios - Biblioteca UDB</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard">
                <i class="fas fa-book"></i> Biblioteca UDB
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="dashboard">
                            <i class="fas fa-home"></i> Inicio
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="usuarios">
                            <i class="fas fa-users"></i> Usuarios
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="ejemplares">
                            <i class="fas fa-book-open"></i> Ejemplares
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="prestamos">
                            <i class="fas fa-handshake"></i> Préstamos
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="logout">
                            <i class="fas fa-sign-out-alt"></i> Salir
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    
    <div class="container mt-4">
        <h2 class="mb-4">
            <i class="fas fa-users text-primary"></i> Gestión de Usuarios
        </h2>
        
        <!-- Mensajes -->
        <% if (mensaje != null) { %>
            <div class="alert alert-success alert-dismissible fade show">
                <i class="fas fa-check-circle"></i> <%= mensaje %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-danger alert-dismissible fade show">
                <i class="fas fa-exclamation-circle"></i> <%= error %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <% } %>
        
        <!-- Card principal -->
        <div class="card shadow-sm mb-4">
            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                <h4 class="mb-0">
                    <i class="fas fa-list"></i> Lista de Usuarios
                </h4>
                <button onclick="mostrarFormulario()" class="btn btn-light btn-sm">
                    <i class="fas fa-user-plus"></i> Nuevo Usuario
                </button>
            </div>
            
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead class="table-light">
                            <tr>
                                <th><i class="fas fa-hashtag"></i> ID</th>
                                <th><i class="fas fa-user"></i> Nombre</th>
                                <th><i class="fas fa-envelope"></i> Email</th>
                                <th><i class="fas fa-user-tag"></i> Tipo</th>
                                <th><i class="fas fa-dollar-sign"></i> Mora</th>
                                <th><i class="fas fa-info-circle"></i> Estado</th>
                                <th class="text-center"><i class="fas fa-cog"></i> Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (usuarios != null && !usuarios.isEmpty()) {
                                for (Usuario u : usuarios) { %>
                                    <tr>
                                        <td><%= u.getId() %></td>
                                        <td><%= u.getNombre() %></td>
                                        <td><%= u.getEmail() %></td>
                                        <td>
                                            <% if ("ADMIN".equals(u.getTipo())) { %>
                                                <span class="badge bg-primary">
                                                    <i class="fas fa-user-shield"></i> ADMIN
                                                </span>
                                            <% } else if ("PROFESOR".equals(u.getTipo())) { %>
                                                <span class="badge bg-success">
                                                    <i class="fas fa-chalkboard-teacher"></i> PROFESOR
                                                </span>
                                            <% } else { %>
                                                <span class="badge bg-info">
                                                    <i class="fas fa-user-graduate"></i> ALUMNO
                                                </span>
                                            <% } %>
                                        </td>
                                        <td>
                                            <% if (u.getMora() > 0) { %>
                                                <span class="text-danger fw-bold">
                                                    $<%= String.format("%.2f", u.getMora()) %>
                                                </span>
                                            <% } else { %>
                                                <span class="text-success">$0.00</span>
                                            <% } %>
                                        </td>
                                        <td>
                                            <% if (u.isActivo()) { %>
                                                <span class="badge bg-success">Activo</span>
                                            <% } else { %>
                                                <span class="badge bg-secondary">Inactivo</span>
                                            <% } %>
                                        </td>
                                        <td class="text-center">
                                            <button onclick="editarUsuario(<%= u.getId() %>, '<%= u.getNombre() %>', '<%= u.getEmail() %>', '<%= u.getTipo() %>')" 
                                                    class="btn btn-sm btn-warning">
                                                <i class="fas fa-edit"></i> Editar
                                            </button>
                                        </td>
                                    </tr>
                            <%  }
                            } else { %>
                                <tr>
                                    <td colspan="7" class="text-center py-5">
                                        <i class="fas fa-users fa-3x text-muted mb-3"></i>
                                        <p class="text-muted">No hay usuarios registrados</p>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
        
        <!-- Formulario crear (oculto por defecto) -->
        <div id="formNuevo" style="display: none;">
            <div class="card shadow-sm mb-4">
                <div class="card-header bg-success text-white">
                    <h4 class="mb-0">
                        <i class="fas fa-user-plus"></i> Crear Nuevo Usuario
                    </h4>
                </div>
                <div class="card-body">
                    <form method="post" action="usuarios">
                        <input type="hidden" name="action" value="crear">
                        
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-bold">
                                    <i class="fas fa-user"></i> Nombre Completo
                                </label>
                                <input type="text" class="form-control" name="nombre" placeholder="Ej: Juan Pérez" required>
                            </div>
                            
                            <div class="col-md-6">
                                <label class="form-label fw-bold">
                                    <i class="fas fa-envelope"></i> Email
                                </label>
                                <input type="email" class="form-control" name="email" placeholder="Ej: juan@udb.edu.sv" required>
                            </div>
                            
                            <div class="col-md-6">
                                <label class="form-label fw-bold">
                                    <i class="fas fa-lock"></i> Contraseña
                                </label>
                                <input type="password" class="form-control" name="password" placeholder="Mínimo 4 caracteres" required>
                            </div>
                            
                            <div class="col-md-6">
                                <label class="form-label fw-bold">
                                    <i class="fas fa-user-tag"></i> Tipo de Usuario
                                </label>
                                <select class="form-select" name="tipo" required>
                                    <option value="">Seleccione...</option>
                                    <option value="ADMIN">Administrador</option>
                                    <option value="PROFESOR">Profesor</option>
                                    <option value="ALUMNO">Alumno</option>
                                </select>
                            </div>
                        </div>
                        
                        <div class="d-flex gap-2 mt-4">
                            <button type="submit" class="btn btn-success">
                                <i class="fas fa-save"></i> Crear Usuario
                            </button>
                            <button type="button" onclick="ocultarFormulario()" class="btn btn-secondary">
                                <i class="fas fa-times"></i> Cancelar
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        
        <!-- Formulario editar (oculto por defecto) -->
        <div id="formEditar" style="display: none;">
            <div class="card shadow-sm mb-4">
                <div class="card-header bg-warning text-dark">
                    <h4 class="mb-0">
                        <i class="fas fa-edit"></i> Editar Usuario
                    </h4>
                </div>
                <div class="card-body">
                    <form method="post" action="usuarios">
                        <input type="hidden" name="action" value="actualizar">
                        <input type="hidden" name="id" id="editId">
                        
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-bold">
                                    <i class="fas fa-user"></i> Nombre Completo
                                </label>
                                <input type="text" class="form-control" name="nombre" id="editNombre" required>
                            </div>
                            
                            <div class="col-md-6">
                                <label class="form-label fw-bold">
                                    <i class="fas fa-envelope"></i> Email
                                </label>
                                <input type="email" class="form-control" name="email" id="editEmail" required>
                            </div>
                            
                            <div class="col-md-6">
                                <label class="form-label fw-bold">
                                    <i class="fas fa-user-tag"></i> Tipo de Usuario
                                </label>
                                <select class="form-select" name="tipo" id="editTipo" required>
                                    <option value="ADMIN">Administrador</option>
                                    <option value="PROFESOR">Profesor</option>
                                    <option value="ALUMNO">Alumno</option>
                                </select>
                            </div>
                        </div>
                        
                        <div class="d-flex gap-2 mt-4">
                            <button type="submit" class="btn btn-warning">
                                <i class="fas fa-save"></i> Guardar Cambios
                            </button>
                            <button type="button" onclick="ocultarFormulario()" class="btn btn-secondary">
                                <i class="fas fa-times"></i> Cancelar
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function mostrarFormulario() {
            document.getElementById('formNuevo').style.display = 'block';
            document.getElementById('formEditar').style.display = 'none';
            window.scrollTo({top: document.body.scrollHeight, behavior: 'smooth'});
        }
        
        function editarUsuario(id, nombre, email, tipo) {
            document.getElementById('editId').value = id;
            document.getElementById('editNombre').value = nombre;
            document.getElementById('editEmail').value = email;
            document.getElementById('editTipo').value = tipo;
            
            document.getElementById('formNuevo').style.display = 'none';
            document.getElementById('formEditar').style.display = 'block';
            window.scrollTo({top: document.body.scrollHeight, behavior: 'smooth'});
        }
        
        function ocultarFormulario() {
            document.getElementById('formNuevo').style.display = 'none';
            document.getElementById('formEditar').style.display = 'none';
        }
    </script>
</body>
</html>