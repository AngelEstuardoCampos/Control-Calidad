<%-- 
    Document   : dashboard-content
    Created on : 24 nov. 2025, 17:54:10
    Author     : MINEDUCYT
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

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
                        <th>Observaciones</