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
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <nav class="navbar">
        <h1>Catálogo de Ejemplares</h1>
        <div class="navbar-menu">
            <a href="dashboard">Inicio</a>
            <% if ("ADMIN".equals(usuario.getTipo())) { %>
                <a href="usuarios">Usuarios</a>
                <a href="prestamos">Préstamos</a>
            <% } %>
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
        
        <!-- Búsqueda -->
        <div class="card">
            <h3>Buscar Ejemplares</h3>
            <form method="get" action="ejemplares" class="flex gap-1" style="align-items: flex-end;">
                <input type="hidden" name="action" value="buscar">
                
                <div class="form-group" style="flex: 0 0 200px; margin-bottom: 0;">
                    <label>Buscar por</label>
                    <select name="criterio">
                        <option value="titulo">Título</option>
                        <option value="autor">Autor</option>
                    </select>
                </div>
                
                <div class="form-group" style="flex: 1; margin-bottom: 0;">
                    <label>Término de búsqueda</label>
                    <input type="text" name="valor" placeholder="Ingrese término...">
                </div>
                
                <button type="submit" class="btn">Buscar</button>
                <a href="ejemplares" class="btn btn-secondary">Limpiar</a>
            </form>
        </div>
        
        <!-- Lista de ejemplares -->
        <div class="card">
            <div class="flex justify-between items-center mb-2">
                <h2>Lista de Ejemplares</h2>
                <div class="flex gap-1">
                    <% if (esAdmin != null && esAdmin) { %>
                        <button onclick="mostrarFormNuevo()" class="btn">
                            Nuevo Ejemplar
                        </button>
                    <% } %>
                    <a href="ejemplares?action=disponibles" class="btn btn-success">
                        Ver Disponibles
                    </a>
                </div>
            </div>
            
            <table>
                <thead>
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
                                <td><%= e.getTipo() %></td>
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
                                        <span class="badge badge-devuelto">
                                            <%= e.getCantidadDisponible() %>
                                        </span>
                                    <% } else { %>
                                        <span class="badge badge-activo">0</span>
                                    <% } %>
                                </td>
                                <td><%= e.getCantidadTotal() %></td>
                                <% if (esAdmin != null && esAdmin) { %>
                                <td>
                                    <button onclick="editarCantidades(<%= e.getId() %>, <%= e.getCantidadTotal() %>, <%= e.getCantidadDisponible() %>)" 
                                            class="btn btn-secondary" style="padding: 0.3rem 0.8rem; font-size: 0.85rem;">
                                        Editar
                                    </button>
                                </td>
                                <% } %>
                            </tr>
                    <%  }
                    } else { %>
                        <tr>
                            <td colspan="<%= (esAdmin != null && esAdmin) ? "8" : "7" %>" style="text-align: center;">
                                No se encontraron ejemplares
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        
        <!-- Formulario nuevo ejemplar (solo admin) -->
        <% if (esAdmin != null && esAdmin) { %>
        <div id="formNuevo" style="display: none;">
            <div class="card">
                <h3>Agregar Nuevo Ejemplar</h3>
                
                <form method="post" action="ejemplares">
                    <input type="hidden" name="action" value="crear">
                    
                    <div class="form-group">
                        <label>Título *</label>
                        <input type="text" name="titulo" required>
                    </div>
                    
                    <div class="grid">
                        <div class="form-group">
                            <label>Tipo *</label>
                            <select name="tipo" id="tipoEjemplar" required onchange="mostrarCampos()">
                                <option value="">Seleccione...</option>
                                <option value="LIBRO">Libro</option>
                                <option value="REVISTA">Revista</option>
                                <option value="CD">CD</option>
                                <option value="TESIS">Tesis</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label>Ubicación *</label>
                            <input type="text" name="ubicacion" placeholder="Ej: Estante A-15" required>
                        </div>
                        
                        <div class="form-group">
                            <label>Cantidad Total *</label>
                            <input type="number" name="cantidadTotal" value="1" min="1" required>
                        </div>
                        
                        <div class="form-group">
                            <label>Cantidad Disponible *</label>
                            <input type="number" name="cantidadDisponible" value="1" min="0" required>
                        </div>
                    </div>
                    
                    <!-- Campos específicos para LIBRO -->
                    <div id="camposLibro" style="display: none;">
                        <h4 style="margin-top: 1rem;">Información del Libro</h4>
                        <div class="grid">
                            <div class="form-group">
                                <label>Autor</label>
                                <input type="text" name="autor">
                            </div>
                            <div class="form-group">
                                <label>Editorial</label>
                                <input type="text" name="editorial">
                            </div>
                            <div class="form-group">
                                <label>ISBN</label>
                                <input type="text" name="isbn">
                            </div>
                            <div class="form-group">
                                <label>Año</label>
                                <input type="number" name="anio" min="1900" max="2100">
                            </div>
                        </div>
                    </div>
                    
                    <!-- Campos específicos para REVISTA -->
                    <div id="camposRevista" style="display: none;">
                        <h4 style="margin-top: 1rem;">Información de la Revista</h4>
                        <div class="grid">
                            <div class="form-group">
                                <label>Número</label>
                                <input type="text" name="numeroRevista">
                            </div>
                            <div class="form-group">
                                <label>Periodicidad</label>
                                <input type="text" name="periodicidad" placeholder="Ej: Mensual">
                            </div>
                        </div>
                    </div>
                    
                    <!-- Campos específicos para CD -->
                    <div id="camposCD" style="display: none;">
                        <h4 style="margin-top: 1rem;">Información del CD</h4>
                        <div class="grid">
                            <div class="form-group">
                                <label>Artista</label>
                                <input type="text" name="artista">
                            </div>
                            <div class="form-group">
                                <label>Duración</label>
                                <input type="text" name="duracion" placeholder="Ej: 45:30">
                            </div>
                        </div>
                    </div>
                    
                    <!-- Campos específicos para TESIS -->
                    <div id="camposTesis" style="display: none;">
                        <h4 style="margin-top: 1rem;">Información de la Tesis</h4>
                        <div class="grid">
                            <div class="form-group">
                                <label>Universidad</label>
                                <input type="text" name="universidad">
                            </div>
                            <div class="form-group">
                                <label>Carrera</label>
                                <input type="text" name="carrera">
                            </div>
                        </div>
                    </div>
                    
                    <div class="flex gap-1 mt-2">
                        <button type="submit" class="btn">Agregar Ejemplar</button>
                        <button type="button" onclick="ocultarForm()" class="btn btn-secondary">
                            Cancelar
                        </button>
                    </div>
                </form>
            </div>
        </div>
        
        <!-- Formulario editar cantidades -->
        <div id="formEditar" style="display: none;">
            <div class="card">
                <h3>Actualizar Cantidades</h3>
                
                <form method="post" action="ejemplares">
                    <input type="hidden" name="action" value="actualizar">
                    <input type="hidden" name="id" id="editId">
                    
                    <div class="grid">
                        <div class="form-group">
                            <label>Cantidad Total</label>
                            <input type="number" name="cantidadTotal" id="editTotal" min="1" required>
                        </div>
                        
                        <div class="form-group">
                            <label>Cantidad Disponible</label>
                            <input type="number" name="cantidadDisponible" id="editDisponible" min="0" required>
                        </div>
                    </div>
                    
                    <div class="flex gap-1 mt-2">
                        <button type="submit" class="btn">Guardar Cambios</button>
                        <button type="button" onclick="ocultarForm()" class="btn btn-secondary">
                            Cancelar
                        </button>
                    </div>
                </form>
            </div>
        </div>
        <% } %>
    </div>
    
    <script>
        function mostrarFormNuevo() {
            document.getElementById('formNuevo').style.display = 'block';
            document.getElementById('formEditar').style.display = 'none';
        }
        
        function editarCantidades(id, total, disponible) {
            document.getElementById('editId').value = id;
            document.getElementById('editTotal').value = total;
            document.getElementById('editDisponible').value = disponible;
            
            document.getElementById('formNuevo').style.display = 'none';
            document.getElementById('formEditar').style.display = 'block';
            window.scrollTo(0, document.body.scrollHeight);
        }
        
        function ocultarForm() {
            document.getElementById('formNuevo').style.display = 'none';
            document.getElementById('formEditar').style.display = 'none';
        }
        
        function mostrarCampos() {
            var tipo = document.getElementById('tipoEjemplar').value;
            
            // Ocultar todos
            document.getElementById('camposLibro').style.display = 'none';
            document.getElementById('camposRevista').style.display = 'none';
            document.getElementById('camposCD').style.display = 'none';
            document.getElementById('camposTesis').style.display = 'none';
            
            // Mostrar el correspondiente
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
    </script>
</body>
</html>