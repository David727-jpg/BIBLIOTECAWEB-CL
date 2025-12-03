%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Model.Usuario" %>
<%@ page import="java.util.List" %>
<%
    Usuario usuarioActual = (Usuario) session.getAttribute("usuario");
    if (usuarioActual == null || !"ADMIN".equals(usuarioActual.getTipo())) {
        response.sendRedirect("dashboard");
        return;
    }
    
    List<Usuario> usuarios = (List<Usuario>) request.getAttribute("usuarios");
    Usuario usuarioEditar = (Usuario) request.getAttribute("usuarioEditar");
    String mensaje = (String) request.getAttribute("mensaje");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Usuarios - Sistema Biblioteca UDB</title>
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
            gap: 15px;
        }
        
        .btn-navbar {
            background: rgba(255,255,255,0.2);
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s;
            font-size: 14px;
        }
        
        .btn-navbar:hover {
            background: rgba(255,255,255,0.3);
        }
        
        .container {
            max-width: 1400px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        
        .header-section h2 {
            color: #333;
            font-size: 28px;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }
        
        .alert {
            padding: 15px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .alert-success {
            background: #d4edda;
            border: 1px solid #c3e6cb;
            color: #155724;
        }
        
        .alert-error {
            background: #f8d7da;
            border: 1px solid #f5c6cb;
            color: #721c24;
        }
        
        .card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 30px;
        }
        
        .card h3 {
            color: #333;
            margin-bottom: 20px;
            font-size: 20px;
        }
        
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .form-group {
            display: flex;
            flex-direction: column;
        }
        
        .form-group label {
            color: #555;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 8px;
        }
        
        .form-group input,
        .form-group select {
            padding: 12px;
            border: 2px solid #e1e8ed;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s;
        }
        
        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        .form-actions {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
            margin-top: 20px;
        }
        
        .btn-secondary {
            background: #6c757d;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            transition: all 0.3s;
        }
        
        .btn-secondary:hover {
            background: #5a6268;
        }
        
        .search-bar {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }
        
        .search-bar input {
            flex: 1;
            padding: 12px;
            border: 2px solid #e1e8ed;
            border-radius: 8px;
            font-size: 14px;
        }
        
        .table-container {
            overflow-x: auto;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        thead {
            background: #f8f9fa;
        }
        
        th {
            padding: 15px;
            text-align: left;
            color: #555;
            font-weight: 600;
            font-size: 14px;
            border-bottom: 2px solid #dee2e6;
        }
        
        td {
            padding: 15px;
            border-bottom: 1px solid #dee2e6;
            font-size: 14px;
            color: #333;
        }
        
        tbody tr:hover {
            background: #f8f9fa;
        }
        
        .badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .badge-admin { background: #667eea; color: white; }
        .badge-profesor { background: #38ef7d; color: white; }
        .badge-alumno { background: #4facfe; color: white; }
        
        .btn-action {
            padding: 6px 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 12px;
            margin-right: 5px;
            transition: all 0.3s;
        }
        
        .btn-edit {
            background: #ffc107;
            color: #333;
        }
        
        .btn-edit:hover {
            background: #ffb300;
        }
        
        .btn-delete {
            background: #dc3545;
            color: white;
        }
        
        .btn-delete:hover {
            background: #c82333;
        }
        
        .btn-reset {
            background: #17a2b8;
            color: white;
        }
        
        .btn-reset:hover {
            background: #138496;
        }
        
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.5);
            z-index: 1000;
            align-items: center;
            justify-content: center;
        }
        
        .modal.active {
            display: flex;
        }
        
        .modal-content {
            background: white;
            border-radius: 12px;
            padding: 30px;
            max-width: 600px;
            width: 90%;
            max-height: 90vh;
            overflow-y: auto;
        }
        
        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .modal-header h3 {
            margin: 0;
            color: #333;
        }
        
        .btn-close {
            background: none;
            border: none;
            font-size: 24px;
            cursor: pointer;
            color: #999;
        }
        
        .btn-close:hover {
            color: #333;
        }
        
        .stats-mini {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
        }
        
        .stat-mini {
            flex: 1;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px;
            border-radius: 8px;
            text-align: center;
        }
        
        .stat-mini h4 {
            font-size: 24px;
            margin-bottom: 5px;
        }
        
        .stat-mini p {
            font-size: 12px;
            opacity: 0.9;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <h1> Gestión de Usuarios</h1>
        <div class="navbar-right">
            <a href="dashboard" class="btn-navbar"> Dashboard</a>
            <a href="logout" class="btn-navbar"> Cerrar Sesión</a>
        </div>
    </nav>
    
    <div class="container">
        <% if (mensaje != null) { %>
            <div class="alert alert-success">
                ? <%= mensaje %>
            </div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-error">
                 <%= error %>
            </div>
        <% } %>
        
        <!-- Estadísticas Mini -->
        <div class="stats-mini">
            <div class="stat-mini">
                <h4><%= usuarios != null ? usuarios.size() : 0 %></h4>
                <p>Total Usuarios</p>
            </div>
            <div class="stat-mini">
                <h4><%= usuarios != null ? usuarios.stream().filter(u -> "ADMIN".equals(u.getTipo())).count() : 0 %></h4>
                <p>Administradores</p>
            </div>
            <div class="stat-mini">
                <h4><%= usuarios != null ? usuarios.stream().filter(u -> "PROFESOR".equals(u.getTipo())).count() : 0 %></h4>
                <p>Profesores</p>
            </div>
            <div class="stat-mini">
                <h4><%= usuarios != null ? usuarios.stream().filter(u -> "ALUMNO".equals(u.getTipo())).count() : 0 %></h4>
                <p>Alumnos</p>
            </div>
        </div>
        
        <!-- Sección de búsqueda y botón nuevo -->
        <div class="card">
            <div class="header-section">
                <h3> Lista de Usuarios</h3>
                <button class="btn-primary" onclick="mostrarModalCrear()">
                     Nuevo Usuario
                </button>
            </div>
            
            <div class="search-bar">
                <input type="text" id="searchInput" placeholder="? Buscar por nombre o email..." onkeyup="filtrarTabla()">
            </div>
            
            <div class="table-container">
                <table id="tablaUsuarios">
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
                                    <td><%= u.isActivo() ? "? Activo" : "? Inactivo" %></td>
                                    <td>
                                        <button class="btn-action btn-edit" onclick="editarUsuario(<%= u.getId() %>, '<%= u.getNombre() %>', '<%= u.getEmail() %>', '<%= u.getTipo() %>')">
                                             Editar
                                        </button>
                                        <button class="btn-action btn-reset" onclick="restablecerPassword('<%= u.getEmail() %>')">
                                             Reset Password
                                        </button>
                                    </td>
                                </tr>
                        <%  }
                        } else { %>
                            <tr>
                                <td colspan="7" style="text-align: center; padding: 30px;">
                                    No hay usuarios registrados
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <!-- Modal Crear Usuario -->
    <div id="modalCrear" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3> Crear Nuevo Usuario</h3>
                <button class="btn-close" onclick="cerrarModal('modalCrear')">&times;</button>
            </div>
            
            <form method="post" action="usuarios">
                <input type="hidden" name="action" value="crear">
                
                <div class="form-grid">
                    <div class="form-group">
                        <label> Nombre Completo *</label>
                        <input type="text" name="nombre" required>
                    </div>
                    
                    <div class="form-group">
                        <label> Email *</label>
                        <input type="email" name="email" required>
                    </div>
                    
                    <div class="form-group">
                        <label> Contraseña *</label>
                        <input type="password" name="password" required>
                    </div>
                    
                    <div class="form-group">
                        <label> Tipo de Usuario *</label>
                        <select name="tipo" required>
                            <option value="">Seleccione...</option>
                            <option value="ADMIN">Administrador</option>
                            <option value="PROFESOR">Profesor</option>
                            <option value="ALUMNO">Alumno</option>
                        </select>
                    </div>
                </div>
                
                <div class="form-actions">
                    <button type="button" class="btn-secondary" onclick="cerrarModal('modalCrear')">
                        Cancelar
                    </button>
                    <button type="submit" class="btn-primary">
                         Crear Usuario
                    </button>
                </div>
            </form>
        </div>
    </div>
    
    <!-- Modal Editar Usuario -->
    <div id="modalEditar" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3> Editar Usuario</h3>
                <button class="btn-close" onclick="cerrarModal('modalEditar')">&times;</button>
            </div>
            
            <form method="post" action="usuarios">
                <input type="hidden" name="action" value="actualizar">
                <input type="hidden" name="id" id="editId">
                
                <div class="form-grid">
                    <div class="form-group">
                        <label> Nombre Completo *</label>
                        <input type="text" name="nombre" id="editNombre" required>
                    </div>
                    
                    <div class="form-group">
                        <label> Email *</label>
                        <input type="email" name="email" id="editEmail" required>
                    </div>
                    
                    <div class="form-group">
                        <label> Tipo de Usuario *</label>
                        <select name="tipo" id="editTipo" required>
                            <option value="ADMIN">Administrador</option>
                            <option value="PROFESOR">Profesor</option>
                            <option value="ALUMNO">Alumno</option>
                        </select>
                    </div>
                </div>
                
                <div class="form-actions">
                    <button type="button" class="btn-secondary" onclick="cerrarModal('modalEditar')">
                        Cancelar
                    </button>
                    <button type="submit" class="btn-primary">
                         Guardar Cambios
                    </button>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        function mostrarModalCrear() {
            document.getElementById('modalCrear').classList.add('active');
        }
        
        function cerrarModal(modalId) {
            document.getElementById(modalId).classList.remove('active');
        }
        
        function editarUsuario(id, nombre, email, tipo) {
            document.getElementById('editId').value = id;
            document.getElementById('editNombre').value = nombre;
            document.getElementById('editEmail').value = email;
            document.getElementById('editTipo').value = tipo;
            document.getElementById('modalEditar').classList.add('active');
        }
        
        function restablecerPassword(email) {
            if (confirm('¿Está seguro de restablecer la contraseña de este usuario?')) {
                const form = document.createElement('form');
                form.method = 'POST';
                form.action = 'usuarios';
                
                const actionInput = document.createElement('input');
                actionInput.type = 'hidden';
                actionInput.name = 'action';
                actionInput.value = 'restablecer';
                
                const emailInput = document.createElement('input');
                emailInput.type = 'hidden';
                emailInput.name = 'email';
                emailInput.value = email;
                
                form.appendChild(actionInput);
                form.appendChild(emailInput);
                document.body.appendChild(form);
                form.submit();
            }
        }
        
        function filtrarTabla() {
            const input = document.getElementById('searchInput');
            const filter = input.value.toLowerCase();
            const table = document.getElementById('tablaUsuarios');
            const rows = table.getElementsByTagName('tr');
            
            for (let i = 1; i < rows.length; i++) {
                const cells = rows[i].getElementsByTagName('td');
                let encontrado = false;
                
                for (let j = 0; j < cells.length; j++) {
                    const cell = cells[j];
                    if (cell) {
                        const textValue = cell.textContent || cell.innerText;
                        if (textValue.toLowerCase().indexOf(filter) > -1) {
                            encontrado = true;
                            break;
                        }
                    }
                }
                
                rows[i].style.display = encontrado ? '' : 'none';
            }
        }
        
        // Cerrar modal al hacer clic fuera
        window.onclick = function(event) {
            if (event.target.classList.contains('modal')) {
                event.target.classList.remove('active');
            }
        }
    </script>
</body>
</html>