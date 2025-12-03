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
    Boolean soloDisponibles = (Boolean) request.getAttribute("soloDisponibles");
    String mensaje = (String) request.getAttribute("mensaje");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catálogo de Ejemplares - Sistema Biblioteca UDB</title>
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
        
        .navbar h1 { font-size: 24px; }
        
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
        
        .btn-navbar:hover { background: rgba(255,255,255,0.3); }
        
        .container {
            max-width: 1400px;
            margin: 30px auto;
            padding: 0 20px;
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
        
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .header-section h3 { color: #333; }
        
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
        
        .search-section {
            background: white;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        
        .search-form {
            display: grid;
            grid-template-columns: 200px 1fr auto auto;
            gap: 15px;
            align-items: end;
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
        
        .btn-search {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            height: fit-content;
        }
        
        .btn-clear {
            background: #6c757d;
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            height: fit-content;
        }
        
        .ejemplares-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }
        
        .ejemplar-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            transition: all 0.3s;
            border: 2px solid transparent;
        }
        
        .ejemplar-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            border-color: #667eea;
        }
        
        .ejemplar-header {
            display: flex;
            justify-content: space-between;
            align-items: start;
            margin-bottom: 15px;
        }
        
        .ejemplar-icon {
            font-size: 40px;
            width: 60px;
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 12px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        .ejemplar-tipo {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .tipo-libro { background: #e3f2fd; color: #1976d2; }
        .tipo-revista { background: #f3e5f5; color: #7b1fa2; }
        .tipo-cd { background: #fff3e0; color: #e65100; }
        .tipo-tesis { background: #e8f5e9; color: #388e3c; }
        
        .ejemplar-title {
            font-size: 18px;
            color: #333;
            margin: 10px 0;
            font-weight: 600;
        }
        
        .ejemplar-info {
            color: #666;
            font-size: 14px;
            margin: 5px 0;
        }
        
        .ejemplar-info strong {
            color: #333;
        }
        
        .disponibilidad {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid #e1e8ed;
        }
        
        .disponibilidad-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .badge-disponible {
            background: #d4edda;
            color: #155724;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .badge-agotado {
            background: #f8d7da;
            color: #721c24;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .btn-action {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 12px;
            transition: all 0.3s;
            margin-right: 5px;
        }
        
        .btn-details {
            background: #17a2b8;
            color: white;
        }
        
        .btn-edit {
            background: #ffc107;
            color: #333;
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
        
        .modal.active { display: flex; }
        
        .modal-content {
            background: white;
            border-radius: 12px;
            padding: 30px;
            max-width: 700px;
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
        
        .btn-close {
            background: none;
            border: none;
            font-size: 24px;
            cursor: pointer;
            color: #999;
        }
        
        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
            margin-bottom: 20px;
        }
        
        .form-group-full {
            grid-column: 1 / -1;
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
        }
        
        .stats-bar {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-item {
            flex: 1;
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            text-align: center;
        }
        
        .stat-item h4 {
            font-size: 32px;
            color: #667eea;
            margin-bottom: 5px;
        }
        
        .stat-item p {
            color: #666;
            font-size: 14px;
        }
        
        .no-results {
            text-align: center;
            padding: 60px 20px;
            color: #999;
        }
        
        .no-results-icon {
            font-size: 80px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <h1> Catálogo de Ejemplares</h1>
        <div class="navbar-right">
            <a href="dashboard" class="btn-navbar"> Dashboard</a>
            <a href="logout" class="btn-navbar"> Cerrar Sesión</a>
        </div>
    </nav>
    
    <div class="container">
        <% if (mensaje != null) { %>
            <div class="alert alert-success"> <%= mensaje %></div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-error"> <%= error %></div>
        <% } %>
        
        <!-- Estadísticas -->
        <div class="stats-bar">
            <div class="stat-item">
                <h4><%= ejemplares != null ? ejemplares.size() : 0 %></h4>
                <p>Total Ejemplares</p>
            </div>
            <div class="stat-item">
                <h4><%= ejemplares != null ? ejemplares.stream().filter(e -> e.getCantidadDisponible() > 0).count() : 0 %></h4>
                <p>Disponibles</p>
            </div>
            <div class="stat-item">
                <h4><%= ejemplares != null ? ejemplares.stream().filter(e -> "LIBRO".equals(e.getTipo())).count() : 0 %></h4>
                <p>Libros</p>
            </div>
            <div class="stat-item">
                <h4><%= ejemplares != null ? ejemplares.stream().filter(e -> "REVISTA".equals(e.getTipo())).count() : 0 %></h4>
                <p>Revistas</p>
            </div>
        </div>
        
        <!-- Barra de búsqueda -->
        <div class="search-section">
            <form class="search-form" method="get" action="ejemplares">
                <input type="hidden" name="action" value="buscar">
                
                <div class="form-group">
                    <label> Buscar por</label>
                    <select name="criterio" id="criterio">
                        <option value="titulo">Título</option>
                        <option value="autor">Autor</option>
                        <option value="tipo">Tipo</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label>Término de búsqueda</label>
                    <input type="text" name="valor" placeholder="Ingrese término..." id="valorBusqueda">
                </div>
                
                <button type="submit" class="btn-search"> Buscar</button>
                <a href="ejemplares" class="btn-clear"> Limpiar</a>
            </form>
        </div>
        
        <!-- Sección de acciones -->
        <div class="card">
            <div class="header-section">
                <h3>Catálogo <%= soloDisponibles != null && soloDisponibles ? "- Solo Disponibles" : "" %></h3>
                <div>
                    <% if (esAdmin != null && esAdmin) { %>
                        <button class="btn-primary" onclick="mostrarModalCrear()">
                             Nuevo Ejemplar
                        </button>
                    <% } %>
                    <a href="ejemplares?action=disponibles" class="btn-primary" style="margin-left: 10px;">
                         Ver Disponibles
                    </a>
                </div>
            </div>
        </div>
        
        <!-- Grid de ejemplares -->
        <% if (ejemplares != null && !ejemplares.isEmpty()) { %>
            <div class="ejemplares-grid">
                <% for (Ejemplar e : ejemplares) { 
                    String tipoClase = "tipo-" + e.getTipo().toLowerCase();
                    String iconoTipo = "LIBRO".equals(e.getTipo()) ? "📕" : 
                                     "REVISTA".equals(e.getTipo()) ? "📰" :
                                     "CD".equals(e.getTipo()) ? "💿" : "📜";
                %>
                    <div class="ejemplar-card">
                        <div class="ejemplar-header">
                            <div class="ejemplar-icon"><%= iconoTipo %></div>
                            <span class="ejemplar-tipo <%= tipoClase %>"><%= e.getTipo() %></span>
                        </div>
                        
                        <h4 class="ejemplar-title"><%= e.getTitulo() %></h4>
                        
                        <div class="ejemplar-info">
                            <% if ("LIBRO".equals(e.getTipo()) && e.getAutor() != null) { %>
                                <strong>Autor:</strong> <%= e.getAutor() %><br>
                                <% if (e.getEditorial() != null) { %>
                                    <strong>Editorial:</strong> <%= e.getEditorial() %><br>
                                <% } %>
                                <% if (e.getAnio() > 0) { %>
                                    <strong>Año:</strong> <%= e.getAnio() %><br>
                                <% } %>
                            <% } else if ("REVISTA".equals(e.getTipo())) { %>
                                <% if (e.getNumeroRevista() != null) { %>
                                    <strong>Número:</strong> <%= e.getNumeroRevista() %><br>
                                <% } %>
                            <% } else if ("CD".equals(e.getTipo())) { %>
                                <% if (e.getArtista() != null) { %>
                                    <strong>Artista:</strong> <%= e.getArtista() %><br>
                                <% } %>
                            <% } else if ("TESIS".equals(e.getTipo())) { %>
                                <% if (e.getUniversidad() != null) { %>
                                    <strong>Universidad:</strong> <%= e.getUniversidad() %><br>
                                <% } %>
                            <% } %>
                            <strong>Ubicación:</strong> <%= e.getUbicacion() %>
                        </div>
                        
                        <div class="disponibilidad">
                            <div class="disponibilidad-info">
                                <% if (e.getCantidadDisponible() > 0) { %>
                                    <span class="badge-disponible"> Disponible</span>
                                <% } else { %>
                                    <span class="badge-agotado"> Agotado</span>
                                <% } %>
                                <span style="font-size: 14px; color: #666;">
                                    <%= e.getCantidadDisponible() %>/<%= e.getCantidadTotal() %>
                                </span>
                            </div>
                            
                            <div>
                                <% if (esAdmin != null && esAdmin) { %>
                                    <button class="btn-action btn-edit" 
                                            onclick="editarCantidades(<%= e.getId() %>, <%= e.getCantidadTotal() %>, <%= e.getCantidadDisponible() %>)">
                                         Editar
                                    </button>
                                <% } %>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>
        <% } else { %>
            <div class="no-results">
                <div class="no-results-icon"></div>
                <h3>No se encontraron ejemplares</h3>
                <p>Intenta con otros criterios de búsqueda</p>
            </div>
        <% } %>
    </div>
    
    <!-- Modal Crear Ejemplar -->
    <div id="modalCrear" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3> Agregar Nuevo Ejemplar</h3>
                <button class="btn-close" onclick="cerrarModal('modalCrear')">&times;</button>
            </div>
            
            <form method="post" action="ejemplares">
                <input type="hidden" name="action" value="crear">
                
                <div class="form-grid">
                    <div class="form-group form-group-full">
                        <label> Título *</label>
                        <input type="text" name="titulo" required>
                    </div>
                    
                    <div class="form-group">
                        <label> Tipo *</label>
                        <select name="tipo" id="tipoEjemplar" required onchange="mostrarCamposEspecificos()">
                            <option value="">Seleccione...</option>
                            <option value="LIBRO">Libro</option>
                            <option value="REVISTA">Revista</option>
                            <option value="CD">CD</option>
                            <option value="TESIS">Tesis</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label> Ubicación *</label>
                        <input type="text" name="ubicacion" placeholder="Ej: Estante A-15" required>
                    </div>
                    
                    <div class="form-group">
                        <label> Cantidad Total *</label>
                        <input type="number" name="cantidadTotal" value="1" min="1" required>
                    </div>
                    
                    <div class="form-group">
                        <label> Cantidad Disponible *</label>
                        <input type="number" name="cantidadDisponible" value="1" min="0" required>
                    </div>
                </div>
                
                <!-- Campos específicos para LIBRO -->
                <div id="camposLibro" style="display: none;">
                    <div class="form-grid">
                        <div class="form-group">
                            <label> Autor</label>
                            <input type="text" name="autor">
                        </div>
                        <div class="form-group">
                            <label> Editorial</label>
                            <input type="text" name="editorial">
                        </div>
                        <div class="form-group">
                            <label> ISBN</label>
                            <input type="text" name="isbn">
                        </div>
                        <div class="form-group">
                            <label> Año</label>
                            <input type="number" name="anio" min="1900" max="2100">
                        </div>
                    </div>
                </div>
                
                <!-- Campos específicos para REVISTA -->
                <div id="camposRevista" style="display: none;">
                    <div class="form-grid">
                        <div class="form-group">
                            <label> Número</label>
                            <input type="text" name="numeroRevista">
                        </div>
                        <div class="form-group">
                            <label> Periodicidad</label>
                            <input type="text" name="periodicidad" placeholder="Ej: Mensual">
                        </div>
                    </div>
                </div>
                
                <!-- Campos específicos para CD -->
                <div id="camposCD" style="display: none;">
                    <div class="form-grid">
                        <div class="form-group">
                            <label> Artista</label>
                            <input type="text" name="artista">
                        </div>
                        <div class="form-group">
                            <label> Duración</label>
                            <input type="text" name="duracion" placeholder="Ej: 45:30">
                        </div>
                    </div>
                </div>
                
                <!-- Campos específicos para TESIS -->
                <div id="camposTesis" style="display: none;">
                    <div class="form-grid">
                        <div class="form-group">
                            <label> Universidad</label>
                            <input type="text" name="universidad">
                        </div>
                        <div class="form-group">
                            <label> Carrera</label>
                            <input type="text" name="carrera">
                        </div>
                    </div>
                </div>
                
                <div class="form-actions">
                    <button type="button" class="btn-secondary" onclick="cerrarModal('modalCrear')">
                        Cancelar
                    </button>
                    <button type="submit" class="btn-primary">
                        ✅ Agregar Ejemplar
                    </button>
                </div>
            </form>
        </div>
    </div>
    
    <!-- Modal Editar Cantidades -->
    <div id="modalEditar" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3> Actualizar Cantidades</h3>
                <button class="btn-close" onclick="cerrarModal('modalEditar')">&times;</button>
            </div>
            
            <form method="post" action="ejemplares">
                <input type="hidden" name="action" value="actualizar">
                <input type="hidden" name="id" id="editId">
                
                <div class="form-grid">
                    <div class="form-group">
                        <label> Cantidad Total</label>
                        <input type="number" name="cantidadTotal" id="editCantidadTotal" min="1" required>
                    </div>
                    
                    <div class="form-group">
                        <label> Cantidad Disponible</label>
                        <input type="number" name="cantidadDisponible" id="editCantidadDisponible" min="0" required>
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
        
        function mostrarCamposEspecificos() {
            const tipo = document.getElementById('tipoEjemplar').value;
            
            // Ocultar todos
            document.getElementById('camposLibro').style.display = 'none';
            document.getElementById('camposRevista').style.display = 'none';
            document.getElementById('camposCD').style.display = 'none';
            document.getElementById('camposTesis').style.display = 'none';
            
            // Mostrar específicos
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
            document.getElementById('editCantidadTotal').value = total;
            document.getElementById('editCantidadDisponible').value = disponible;
            document.getElementById('modalEditar').classList.add('active');
        }
        
        // Cerrar modal al hacer clic fuera
        window.onclick = function(event) {
            if (event.target.classList.contains('modal')) {
                event.target.classList.remove('active');
            }
        }
        
        // Cambiar el input según el criterio seleccionado
        document.getElementById('criterio').addEventListener('change', function() {
            const valorInput = document.getElementById('valorBusqueda');
            if (this.value === 'tipo') {
                valorInput.setAttribute('list', 'tiposList');
            } else {
                valorInput.removeAttribute('list');
            }
        });
    </script>
    
    <!-- Datalist para tipos -->
    <datalist id="tiposList">
        <option value="LIBRO">
        <option value="REVISTA">
        <option value="CD">
        <option value="TESIS">
    </datalist>
</body>
</html>