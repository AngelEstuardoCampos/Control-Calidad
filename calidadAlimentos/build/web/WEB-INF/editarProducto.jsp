<%-- 
    Document   : editarProducto
    Created on : 24 nov. 2025, 17:56:57
    Author     : MINEDUCYT
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Editar Producto - Sistema de Control de Calidad</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
        }
        body {
            background-color: #f5f7fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .page-header {
            background-color: white;
            padding: 20px;
            border-bottom: 1px solid #dee2e6;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="page-header">
        <div class="container">
            <h1><i class="fas fa-edit me-2"></i>Editar Producto</h1>
        </div>
    </div>

    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card shadow">
                    <div class="card-header bg-primary text-white">
                        <h5 class="card-title mb-0">Editar Información del Producto</h5>
                    </div>
                    <div class="card-body">
                        <form action="Controlador" method="POST">
                            <input type="hidden" name="accion" value="editarProducto">
                            <input type="hidden" name="producto_id" value="${producto.producto_id}">
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Nombre del Producto *</label>
                                    <input type="text" class="form-control" name="nombre" value="${producto.nombre}" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Código *</label>
                                    <input type="text" class="form-control" name="codigo" value="${producto.codigo}" required>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Lote *</label>
                                    <input type="text" class="form-control" name="lote" value="${producto.lote}" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Proveedor *</label>
                                    <input type="text" class="form-control" name="proveedor" value="${producto.proveedor}" required>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Fecha de Producción *</label>
                                    <input type="date" class="form-control" name="fecha_produccion" value="${producto.fecha_produccion}" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Fecha de Vencimiento</label>
                                    <input type="date" class="form-control" name="fecha_vencimiento" value="${producto.fecha_vencimiento}">
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Peso</label>
                                    <input type="number" step="0.01" class="form-control" name="peso" value="${producto.peso}">
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Unidad de Medida</label>
                                    <select class="form-control" name="unidad_medida">
                                        <option value="kg" ${producto.unidad_medida == 'kg' ? 'selected' : ''}>Kilogramos (kg)</option>
                                        <option value="g" ${producto.unidad_medida == 'g' ? 'selected' : ''}>Gramos (g)</option>
                                        <option value="lb" ${producto.unidad_medida == 'lb' ? 'selected' : ''}>Libras (lb)</option>
                                        <option value="oz" ${producto.unidad_medida == 'oz' ? 'selected' : ''}>Onzas (oz)</option>
                                        <option value="lt" ${producto.unidad_medida == 'lt' ? 'selected' : ''}>Litros (lt)</option>
                                        <option value="ml" ${producto.unidad_medida == 'ml' ? 'selected' : ''}>Mililitros (ml)</option>
                                    </select>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-12">
                                    <label class="form-label">Estado</label>
                                    <select class="form-control" name="estado">
                                        <option value="ACTIVO" ${producto.estado == 'ACTIVO' ? 'selected' : ''}>Activo</option>
                                        <option value="INACTIVO" ${producto.estado == 'INACTIVO' ? 'selected' : ''}>Inactivo</option>
                                    </select>
                                </div>
                            </div>
                            <div class="d-flex justify-content-between mt-4">
                                <a href="Controlador?accion=dashboard" class="btn btn-secondary">
                                    <i class="fas fa-arrow-left me-1"></i> Cancelar
                                </a>
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-save me-1"></i> Actualizar Producto
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>