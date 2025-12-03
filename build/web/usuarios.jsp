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
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar">
        <h1>Gestión de Usuarios</h1>
        <div class="navbar-menu">
            <a href="dashboard">Inicio</a>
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
        
        <!-- Card principal -->
        <div class="card">
            <div class="flex justify-between items-center mb-2">
                <h2>Lista de Usuarios</h2>
                <button onclick="mostrarFormulario()" class="btn">
                    Nuevo Usuario
                </button>
            </div>
            
            <!-- Tabla de usuarios -->
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nombre</th>
                        <th>Email</th>
                        <th>Tipo</th>
                        <th>Mora</th>
                        <th>Estado</th>
                        <th>Acciones</th>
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
                                    <span class="badge badge-<%= u.getTipo().toLowerCase() %>">
                                        <%= u.getTipo() %>
                                    </span>
                                </td>
                                <td>$<%= String.format("%.2f", u.getMora()) %></td>
                                <td><%= u.isActivo() ? "Activo" : "Inactivo" %></td>
                                <td>
                                    <button onclick="editarUsuario(<%= u.getId() %>, '<%= u.getNombre() %>', '<%= u.getEmail() %>', '<%= u.getTipo() %>')" 
                                            class="btn btn-secondary" style="padding: 0.3rem 0.8rem; font-size: 0.85rem;">
                                        Editar
                                    </button>
                                </td>
                            </tr>
                    <%  }
                    } else { %>
                        <tr>
                            <td colspan="7" style="text-align: center;">
                                No hay usuarios registrados
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        
        <!-- Formulario crear (oculto por defecto) -->
        <div id="formNuevo" style="display: none;">
            <div class="card">
                <h3>Crear Nuevo Usuario</h3>
                
                <form method="post" action="usuarios">
                    <input type="hidden" name="action" value="crear">
                    
                    <div class="form-group">
                        <label>Nombre Completo</label>
                        <input type="text" name="nombre" required>
                    </div>
                    
                    <div class="form-group">
                        <label>Email</label>
                        <input type="email" name="email" required>
                    </div>
                    
                    <div class="form-group">
                        <label>Contraseña</label>
                        <input type="password" name="password" required>
                    </div>
                    
                    <div class="form-group">
                        <label>Tipo de Usuario</label>
                        <select name="tipo" required>
                            <option value="">Seleccione...</option>
                            <option value="ADMIN">Administrador</option>
                            <option value="PROFESOR">Profesor</option>
                            <option value="ALUMNO">Alumno</option>
                        </select>
                    </div>
                    
                    <div class="flex gap-1">
                        <button type="submit" class="btn">Crear Usuario</button>
                        <button type="button" onclick="ocultarFormulario()" class="btn btn-secondary">
                            Cancelar
                        </button>
                    </div>
                </form>
            </div>
        </div>
        
        <!-- Formulario editar (oculto por defecto) -->
        <div id="formEditar" style="display: none;">
            <div class="card">
                <h3>Editar Usuario</h3>
                
                <form method="post" action="usuarios">
                    <input type="hidden" name="action" value="actualizar">
                    <input type="hidden" name="id" id="editId">
                    
                    <div class="form-group">
                        <label>Nombre Completo</label>
                        <input type="text" name="nombre" id="editNombre" required>
                    </div>
                    
                    <div class="form-group">
                        <label>Email</label>
                        <input type="email" name="email" id="editEmail" required>
                    </div>
                    
                    <div class="form-group">
                        <label>Tipo de Usuario</label>
                        <select name="tipo" id="editTipo" required>
                            <option value="ADMIN">Administrador</option>
                            <option value="PROFESOR">Profesor</option>
                            <option value="ALUMNO">Alumno</option>
                        </select>
                    </div>
                    
                    <div class="flex gap-1">
                        <button type="submit" class="btn">Guardar Cambios</button>
                        <button type="button" onclick="ocultarFormulario()" class="btn btn-secondary">
                            Cancelar
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    
    <script>
        function mostrarFormulario() {
            document.getElementById('formNuevo').style.display = 'block';
            document.getElementById('formEditar').style.display = 'none';
            window.scrollTo(0, document.body.scrollHeight);
        }
        
        function editarUsuario(id, nombre, email, tipo) {
            document.getElementById('editId').value = id;
            document.getElementById('editNombre').value = nombre;
            document.getElementById('editEmail').value = email;
            document.getElementById('editTipo').value = tipo;
            
            document.getElementById('formNuevo').style.display = 'none';
            document.getElementById('formEditar').style.display = 'block';
            window.scrollTo(0, document.body.scrollHeight);
        }
        
        function ocultarFormulario() {
            document.getElementById('formNuevo').style.display = 'none';
            document.getElementById('formEditar').style.display = 'none';
        }
    </script>
</body>
</html>