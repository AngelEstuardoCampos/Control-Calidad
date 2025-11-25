<%-- 
    Document   : dashboard
    Created on : 24 nov. 2025, 17:46:03
    Author     : MINEDUCYT
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistema de Control de Calidad - Productos Alimenticios</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
            --accent-color: #e74c3c;
            --success-color: #27ae60;
            --light-bg: #f8f9fa;
            --border-color: #dee2e6;
        }
        
        body {
            background-color: #f5f7fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #333;
        }
        
        .navbar-custom {
            background-color: var(--primary-color);
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .sidebar {
            background-color: white;
            border-right: 1px solid var(--border-color);
            min-height: calc(100vh - 56px);
            box-shadow: 2px 0 5px rgba(0,0,0,0.05);
        }
        
        .sidebar .nav-link {
            color: var(--primary-color);
            padding: 12px 20px;
            border-radius: 0;
            transition: all 0.3s;
        }
        
        .sidebar .nav-link:hover, .sidebar .nav-link.active {
            background-color: var(--secondary-color);
            color: white;
        }
        
        .sidebar .nav-link i {
            margin-right: 10px;
            width: 20px;
            text-align: center;
        }
        
        .card-custom {
            border: none;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            transition: transform 0.3s;
            margin-bottom: 20px;
        }
        
        .card-custom:hover {
            transform: translateY(-5px);
        }
        
        .card-header-custom {
            background-color: white;
            border-bottom: 1px solid var(--border-color);
            padding: 15px 20px;
            border-radius: 10px 10px 0 0 !important;
            font-weight: 600;
        }
        
        .table-custom {
            border-collapse: separate;
            border-spacing: 0;
        }
        
        .table-custom thead th {
            background-color: var(--light-bg);
            border-bottom: 2px solid var(--border-color);
            font-weight: 600;
            padding: 12px 15px;
        }
        
        .table-custom tbody td {
            padding: 12px 15px;
            vertical-align: middle;
        }
        
        .table-custom tbody tr {
            transition: background-color 0.2s;
        }
        
        .table-custom tbody tr:hover {
            background-color: rgba(52, 152, 219, 0.05);
        }
        
        .badge-status {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 500;
        }
        
        .btn-custom {
            border-radius: 6px;
            padding: 8px 16px;
            font-weight: 500;
            transition: all 0.3s;
        }
        
        .btn-primary-custom {
            background-color: var(--secondary-color);
            border-color: var(--secondary-color);
        }
        
        .btn-primary-custom:hover {
            background-color: #2980b9;
            border-color: #2980b9;
            transform: translateY(-2px);
        }
        
        .btn-danger-custom {
            background-color: var(--accent-color);
            border-color: var(--accent-color);
        }
        
        .btn-danger-custom:hover {
            background-color: #c0392b;
            border-color: #c0392b;
        }
        
        .search-box {
            position: relative;
        }
        
        .search-box input {
            padding-left: 40px;
            border-radius: 20px;
        }
        
        .search-box i {
            position: absolute;
            left: 15px;
            top: 12px;
            color: #6c757d;
        }
        
        .page-title {
            color: var(--primary-color);
            font-weight: 600;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid var(--secondary-color);
            display: inline-block;
        }
        
        .stats-card {
            text-align: center;
            padding: 20px;
        }
        
        .stats-card i {
            font-size: 2.5rem;
            margin-bottom: 15px;
            color: var(--secondary-color);
        }
        
        .stats-card .number {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary-color);
        }
        
        .stats-card .label {
            color: #6c757d;
            font-size: 0.9rem;
        }
        
        .modal-content {
            border-radius: 10px;
            border: none;
        }
        
        .modal-header {
            background-color: var(--primary-color);
            color: white;
            border-radius: 10px 10px 0 0;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">
                <i class="fas fa-utensils me-2"></i>
                Control Calidad Alimentos
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown">
                            <i class="fas fa-user-circle me-1"></i> ${sessionScope.username}
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="#"><i class="fas fa-cog me-2"></i> Configuración</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="Controlador?accion=logout"><i class="fas fa-sign-out-alt me-2"></i> Cerrar Sesión</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 sidebar p-0">
                <div class="d-flex flex-column flex-shrink-0 p-3">
                    <ul class="nav nav-pills flex-column mb-auto">
                        <li class="nav-item">
                            <a href="Controlador?accion=dashboard" class="nav-link active">
                                <i class="fas fa-home"></i> Gestión
                            </a>
                        </li>
                        <li>
                            <a href="#" class="nav-link" data-bs-toggle="modal" data-bs-target="#modalProducto">
                                <i class="fas fa-box"></i> Nuevo Producto
                            </a>
                        </li>
                        <li>
                            <a href="#" class="nav-link" data-bs-toggle="modal" data-bs-target="#modalTipoFalla">
                                <i class="fas fa-exclamation-triangle"></i> Nueva Falla
                            </a>
                        </li>
                        <li>
                            <a href="#" class="nav-link" data-bs-toggle="modal" data-bs-target="#modalRevision">
                                <i class="fas fa-clipboard-check"></i> Nueva Revisión
                            </a>
                        </li>
                    </ul>
                </div>
            </div>

            <!-- Main Content -->
            <div class="col-md-9 col-lg-10 ms-sm-auto px-4 py-4">
                <h2 class="page-title">Gestión de Control de Calidad</h2>
                
                <!-- Stats Cards -->
                <div class="row mb-4">
                    <div class="col-md-3">
                        <div class="card card-custom stats-card">
                            <i class="fas fa-box"></i>
                            <div class="number">${productos.size()}</div>
                            <div class="label">Productos Registrados</div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card card-custom stats-card">
                            <i class="fas fa-exclamation-circle"></i>
                            <div class="number">${tipos.size()}</div>
                            <div class="label">Fallas Identificadas</div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card card-custom stats-card">
                            <i class="fas fa-clipboard-list"></i>
                            <div class="number">${revisiones.size()}</div>
                            <div class="label">Revisiones Realizadas</div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card card-custom stats-card">
                            <i class="fas fa-percentage"></i>
                            <div class="number">
                                <c:set var="aprobadas" value="0" />
                                <c:forEach var="revision" items="${revisiones}">
                                    <c:if test="${revision.resultado == 'APROBADO'}">
                                        <c:set var="aprobadas" value="${aprobadas + 1}" />
                                    </c:if>
                                </c:forEach>
                                <c:if test="${revisiones.size() > 0}">
                                    <fmt:formatNumber value="${(aprobadas / revisiones.size()) * 100}" maxFractionDigits="1"/>%
                                </c:if>
                                <c:if test="${revisiones.size() == 0}">
                                    0%
                                </c:if>
                            </div>
                            <div class="label">Tasa de Aprobación</div>
                        </div>
                    </div>
                </div>
                
                <!-- Tabla de Productos -->
                <div class="card card-custom">
                    <div class="card-header card-header-custom d-flex justify-content-between align-items-center">
                        <span><i class="fas fa-box me-2"></i>Productos Alimenticios</span>
                        <div class="d-flex">
                            <div class="search-box me-2">
                                <i class="fas fa-search"></i>
                                <input type="text" class="form-control" placeholder="Buscar producto..." id="searchProducto">
                            </div>
                            <button class="btn btn-primary btn-custom btn-primary-custom" data-bs-toggle="modal" data-bs-target="#modalProducto">
                                <i class="fas fa-plus me-1"></i> Nuevo Producto
                            </button>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-custom table-hover" id="tablaProductos">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Nombre</th>
                                        <th>Código</th>
                                        <th>Lote</th>
                                        <th>Fecha Producción</th>
                                        <th>Proveedor</th>
                                        <th>Estado</th>
                                        <th>Acciones</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="producto" items="${productos}">
                                        <tr>
                                            <td>${producto.producto_id}</td>
                                            <td>${producto.nombre}</td>
                                            <td>${producto.codigo}</td>
                                            <td>${producto.lote}</td>
                                            <td>${producto.fecha_produccion}</td>
                                            <td>${producto.proveedor}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${producto.estado == 'ACTIVO'}">
                                                        <span class="badge badge-status bg-success">Activo</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge badge-status bg-secondary">Inactivo</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <a href="Controlador?accion=editarProducto&id=${producto.producto_id}" 
                                                   class="btn btn-sm btn-primary btn-custom btn-primary-custom">
                                                    <i class="fas fa-edit"></i>
                                                </a>
                                                <a href="Controlador?accion=eliminarProducto&id=${producto.producto_id}" 
                                                   class="btn btn-sm btn-danger btn-custom btn-danger-custom"
                                                   onclick="return confirm('¿Está seguro de eliminar este producto?')">
                                                    <i class="fas fa-trash"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
                
                <!-- Tabla de Tipos de Falla -->
                <div class="card card-custom">
                    <div class="card-header card-header-custom d-flex justify-content-between align-items-center">
                        <span><i class="fas fa-exclamation-triangle me-2"></i>Tipos de Falla</span>
                        <button class="btn btn-primary btn-custom btn-primary-custom" data-bs-toggle="modal" data-bs-target="#modalTipoFalla">
                            <i class="fas fa-plus me-1"></i> Nueva Falla
                        </button>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-custom table-hover">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Nombre</th>
                                        <th>Descripción</th>
                                        <th>Acciones</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="tipo" items="${tipos}">
                                        <tr>
                                            <td>${tipo.tipofalla_id}</td>
                                            <td>${tipo.nombre}</td>
                                            <td>${tipo.descripcion}</td>
                                            <td>
                                                <button class="btn btn-sm btn-primary btn-custom btn-primary-custom">
                                                    <i class="fas fa-edit"></i>
                                                </button>
                                                <button class="btn btn-sm btn-danger btn-custom btn-danger-custom">
                                                    <i class="fas fa-trash"></i>
                                                </button>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
                
                <!-- Tabla de Revisiones -->
                <div class="card card-custom">
                    <div class="card-header card-header-custom d-flex justify-content-between align-items-center">
                        <span><i class="fas fa-clipboard-check me-2"></i>Revisiones de Productos</span>
                        <button class="btn btn-primary btn-custom btn-primary-custom" data-bs-toggle="modal" data-bs-target="#modalRevision">
                            <i class="fas fa-plus me-1"></i> Nueva Revisión
                        </button>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-custom table-hover">
                                <thead>
                                    <tr>
                                        <th>ID Revisión</th>
                                        <th>Producto</th>
                                        <th>Inspector</th>
                                        <th>Fecha Revisión</th>
                                        <th>Resultado</th>
                                        <th>Observaciones</th>
                                        <th>Acciones</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="revision" items="${revisiones}">
                                        <tr>
                                            <td>${revision.revision_id}</td>
                                            <td>
                                                <c:forEach var="producto" items="${productos}">
                                                    <c:if test="${producto.producto_id == revision.producto_id}">
                                                        ${producto.nombre}
                                                    </c:if>
                                                </c:forEach>
                                            </td>
                                            <td>${revision.inspector}</td>
                                            <td>${revision.fecha_revision}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${revision.resultado == 'APROBADO'}">
                                                        <span class="badge badge-status bg-success">Aprobado</span>
                                                    </c:when>
                                                    <c:when test="${revision.resultado == 'RECHAZADO'}">
                                                        <span class="badge badge-status bg-danger">Rechazado</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge badge-status bg-warning text-dark">${revision.resultado}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>${revision.observaciones}</td>
                                            <td>
                                                <button class="btn btn-sm btn-primary btn-custom btn-primary-custom">
                                                    <i class="fas fa-eye"></i>
                                                </button>
                                                <button class="btn btn-sm btn-danger btn-custom btn-danger-custom">
                                                    <i class="fas fa-file-pdf"></i>
                                                </button>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal para Nuevo Producto -->
    <div class="modal fade" id="modalProducto" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-box me-2"></i>Nuevo Producto</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <form action="Controlador" method="POST">
                    <div class="modal-body">
                        <input type="hidden" name="accion" value="agregarProducto">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Nombre del Producto</label>
                                <input type="text" class="form-control" name="nombre" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Código</label>
                                <input type="text" class="form-control" name="codigo" required>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Lote</label>
                                <input type="text" class="form-control" name="lote" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Proveedor</label>
                                <input type="text" class="form-control" name="proveedor" required>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Fecha de Producción</label>
                                <input type="date" class="form-control" name="fecha_produccion" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Fecha de Vencimiento</label>
                                <input type="date" class="form-control" name="fecha_vencimiento">
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Peso</label>
                                <input type="number" step="0.01" class="form-control" name="peso">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Unidad de Medida</label>
                                <select class="form-control" name="unidad_medida">
                                    <option value="kg">Kilogramos (kg)</option>
                                    <option value="g">Gramos (g)</option>
                                    <option value="lb">Libras (lb)</option>
                                    <option value="oz">Onzas (oz)</option>
                                    <option value="lt">Litros (lt)</option>
                                    <option value="ml">Mililitros (ml)</option>
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-primary-custom btn-custom">Guardar Producto</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Modal para Nuevo Tipo de Falla -->
    <div class="modal fade" id="modalTipoFalla" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-exclamation-triangle me-2"></i>Nuevo Tipo de Falla</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <form action="Controlador" method="POST">
                    <div class="modal-body">
                        <input type="hidden" name="accion" value="agregarTipoFalla">
                        <div class="mb-3">
                            <label class="form-label">Nombre de la Falla</label>
                            <input type="text" class="form-control" name="nombre" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Descripción</label>
                            <textarea class="form-control" name="descripcion" rows="3"></textarea>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-primary-custom btn-custom">Guardar Falla</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Modal para Nueva Revisión -->
    <div class="modal fade" id="modalRevision" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-clipboard-check me-2"></i>Nueva Revisión</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <form action="Controlador" method="POST">
                    <div class="modal-body">
                        <input type="hidden" name="accion" value="agregarRevision">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Producto</label>
                                <select class="form-control" name="producto_id" required>
                                    <option value="">Seleccionar Producto</option>
                                    <c:forEach var="producto" items="${productos}">
                                        <option value="${producto.producto_id}">${producto.nombre} - ${producto.lote}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Tipo de Falla (Opcional)</label>
                                <select class="form-control" name="tipofalla_id">
                                    <option value="">Sin falla específica</option>
                                    <c:forEach var="tipo" items="${tipos}">
                                        <option value="${tipo.tipofalla_id}">${tipo.nombre}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Inspector</label>
                                <input type="text" class="form-control" name="inspector" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Fecha de Revisión</label>
                                <input type="datetime-local" class="form-control" name="fecha_revision">
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Resultado</label>
                                <select class="form-control" name="resultado" required>
                                    <option value="APROBADO">Aprobado</option>
                                    <option value="RECHAZADO">Rechazado</option>
                                    <option value="PENDIENTE">Pendiente</option>
                                    <option value="EN_REVISION">En Revisión</option>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Cantidad de Muestra</label>
                                <input type="number" class="form-control" name="cantidad_muestra" value="1" min="1">
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Observaciones</label>
                            <textarea class="form-control" name="observaciones" rows="3"></textarea>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-primary-custom btn-custom">Guardar Revisión</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Búsqueda en tiempo real para productos
        document.getElementById('searchProducto').addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();
            const rows = document.querySelectorAll('#tablaProductos tbody tr');
            
            rows.forEach(row => {
                const text = row.textContent.toLowerCase();
                row.style.display = text.includes(searchTerm) ? '' : 'none';
            });
        });
        
        // Inicializar fecha actual para la revisión
        document.addEventListener('DOMContentLoaded', function() {
            const now = new Date();
            now.setMinutes(now.getMinutes() - now.getTimezoneOffset());
            document.querySelector('input[name="fecha_revision"]').value = now.toISOString().slice(0, 16);
        });
    </script>
</body>
</html>