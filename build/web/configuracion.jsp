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
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Configuración del Sistema - Biblioteca UDB</title>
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
            max-width: 1000px;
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
        
        .card-header {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 25px;
            padding-bottom: 20px;
            border-bottom: 2px solid #f0f0f0;
        }
        
        .card-icon {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
        }
        
        .card-header h2 {
            color: #333;
            flex: 1;
        }
        
        .form-section {
            margin-bottom: 30px;
        }
        
        .form-section h3 {
            color: #555;
            font-size: 18px;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 1px solid #e1e8ed;
        }
        
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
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
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .label-icon {
            font-size: 18px;
        }
        
        .form-group input {
            padding: 12px;
            border: 2px solid #e1e8ed;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s;
        }
        
        .form-group input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        .form-group small {
            color: #999;
            font-size: 12px;
            margin-top: 5px;
        }
        
        .current-value {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 10px;
        }
        
        .current-value strong {
            color: #667eea;
            font-size: 20px;
        }
        
        .info-box {
            background: linear-gradient(135deg, #667eea10 0%, #764ba220 100%);
            border-left: 4px solid #667eea;
            padding: 20px;
            border-radius: 8px;
            margin: 20px 0;
        }
        
        .info-box h4 {
            color: #667eea;
            margin-bottom: 10px;
        }
        
        .info-box ul {
            margin-left: 20px;
        }
        
        .info-box li {
            color: #666;
            margin: 8px 0;
            font-size: 14px;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 14px 30px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s;
            width: 100%;
            margin-top: 20px;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            text-align: center;
        }
        
        .stat-card-icon {
            font-size: 40px;
            margin-bottom: 10px;
        }
        
        .stat-card h4 {
            color: #667eea;
            font-size: 28px;
            margin-bottom: 5px;
        }
        
        .stat-card p {
            color: #666;
            font-size: 14px;
        }
        
        .warning-box {
            background: #fff3cd;
            border: 1px solid #ffeaa7;
            border-radius: 8px;
            padding: 15px;
            margin: 20px 0;
            display: flex;
            gap: 10px;
        }
        
        .warning-box-icon {
            font-size: 24px;
        }
        
        .warning-box-content {
            flex: 1;
        }
        
        .warning-box h4 {
            color: #856404;
            margin-bottom: 5px;
        }
        
        .warning-box p {
            color: #856404;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <h1>⚙️ Configuración del Sistema</h1>
        <div class="navbar-right">
            <a href="dashboard" class="btn-navbar">🏠 Dashboard</a>
            <a href="logout" class="btn-navbar">🚪 Cerrar Sesión</a>
        </div>
    </nav>
    
    <div class="container">
        <% if (mensaje != null) { %>
            <div class="alert alert-success">✅ <%= mensaje %></div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-error">❌ <%= error %></div>
        <% } %>
        
        <!-- Configuración Actual -->
        <% if (config != null) { %>
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-card-icon">📚</div>
                    <h4><%= config.getPrestamosMaximos() %></h4>
                    <p>Préstamos Máximos</p>
                </div>
                
                <div class="stat-card">
                    <div class="stat-card-icon">💰</div>
                    <h4>$<%= String.format("%.2f", config.getMoraDiaria()) %></h4>
                    <p>Mora Diaria</p>
                </div>
                
                <div class="stat-card">
                    <div class="stat-card-icon">📅</div>
                    <h4><%= config.getDiasPrestamo() %></h4>
                    <p>Días de Préstamo</p>
                </div>
            </div>
        <% } %>
        
        <!-- Formulario de Configuración -->
        <div class="card">
            <div class="card-header">
                <div class="card-icon">⚙️</div>
                <h2>Parámetros del Sistema</h2>
            </div>
            
            <div class="warning-box">
                <div class="warning-box-icon">⚠️</div>
                <div class="warning-box-content">
                    <h4>Importante</h4>
                    <p>Los cambios en la configuración se aplicarán inmediatamente a todos los nuevos préstamos. Los préstamos existentes mantendrán las reglas con las que fueron creados.</p>
                </div>
            </div>
            
            <form method="post" action="configuracion">
                <div class="form-section">
                    <h3>📚 Límite de Préstamos</h3>
                    
                    <% if (config != null) { %>
                        <div class="current-value">
                            Valor actual: <strong><%= config.getPrestamosMaximos() %></strong> préstamos por usuario
                        </div>
                    <% } %>
                    
                    <div class="form-group">
                        <label>
                            <span class="label-icon">🔢</span>
                            Número máximo de préstamos simultáneos
                        </label>
                        <input 
                            type="number" 
                            name="maxPrestamos" 
                            value="<%= config != null ? config.getPrestamosMaximos() : 3 %>"
                            min="1" 
                            max="10" 
                            required>
                        <small>Cantidad de ejemplares que un usuario puede tener prestados al mismo tiempo (1-10)</small>
                    </div>
                </div>
                
                <div class="form-section">
                    <h3>💰 Configuración de Mora</h3>
                    
                    <% if (config != null) { %>
                        <div class="current-value">
                            Valor actual: <strong>$<%= String.format("%.2f", config.getMoraDiaria()) %></strong> por día de retraso
                        </div>
                    <% } %>
                    
                    <div class="form-group">
                        <label>
                            <span class="label-icon">💵</span>
                            Mora diaria por retraso
                        </label>
                        <input 
                            type="number" 
                            name="moraDiaria" 
                            value="<%= config != null ? config.getMoraDiaria() : 2.50 %>"
                            min="0" 
                            max="100" 
                            step="0.50" 
                            required>
                        <small>Monto en dólares que se cobra por cada día de retraso (0-100)</small>
                    </div>
                </div>
                
                <div class="form-section">
                    <h3>📅 Duración del Préstamo</h3>
                    
                    <% if (config != null) { %>
                        <div class="current-value">
                            Valor actual: <strong><%= config.getDiasPrestamo() %></strong> días
                        </div>
                    <% } %>
                    
                    <div class="form-group">
                        <label>
                            <span class="label-icon">⏰</span>
                            Días permitidos para cada préstamo
                        </label>
                        <input 
                            type="number" 
                            name="diasPrestamo" 
                            value="<%= config != null ? config.getDiasPrestamo() : 15 %>"
                            min="1" 
                            max="90" 
                            required>
                        <small>Número de días que el usuario tiene para devolver el ejemplar (1-90)</small>
                    </div>
                </div>
                
                <div class="info-box">
                    <h4>ℹ️ Recomendaciones</h4>
                    <ul>
                        <li><strong>Préstamos Máximos:</strong> Se recomienda entre 3-5 ejemplares para uso académico estándar</li>
                        <li><strong>Mora Diaria:</strong> El rango típico es de $1.00 a $5.00 por día</li>
                        <li><strong>Días de Préstamo:</strong> 15 días es el estándar para bibliotecas universitarias</li>
                        <li>Considere los períodos académicos (exámenes, vacaciones) al configurar estos valores</li>
                    </ul>
                </div>
                
                <button type="submit" class="btn-primary">
                    ✅ Guardar Configuración
                </button>
            </form>
        </div>
        
        <!-- Información Adicional -->
        <div class="card">
            <div class="card-header">
                <div class="card-icon">📊</div>
                <h2>Cálculo de Mora - Ejemplos</h2>
            </div>
            
            <% if (config != null) { 
                double moraDiaria = config.getMoraDiaria();
                int diasPrestamo = config.getDiasPrestamo();
            %>
                <div class="form-grid">
                    <div style="padding: 15px; background: #f8f9fa; border-radius: 8px;">
                        <h4 style="color: #667eea; margin-bottom: 10px;">1 día de retraso</h4>
                        <p style="color: #666;">Mora: <strong>$<%= String.format("%.2f", moraDiaria) %></strong></p>
                        <small style="color: #999;">Se aplicaría el día <%= diasPrestamo + 1 %></small>
                    </div>
                    
                    <div style="padding: 15px; background: #f8f9fa; border-radius: 8px;">
                        <h4 style="color: #667eea; margin-bottom: 10px;">5 días de retraso</h4>
                        <p style="color: #666;">Mora: <strong>$<%= String.format("%.2f", moraDiaria * 5) %></strong></p>
                        <small style="color: #999;">Se aplicaría el día <%= diasPrestamo + 5 %></small>
                    </div>
                    
                    <div style="padding: 15px; background: #f8f9fa; border-radius: 8px;">
                        <h4 style="color: #667eea; margin-bottom: 10px;">10 días de retraso</h4>
                        <p style="color: #666;">Mora: <strong>$<%= String.format("%.2f", moraDiaria * 10) %></strong></p>
                        <small style="color: #999;">Se aplicaría el día <%= diasPrestamo + 10 %></small>
                    </div>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>