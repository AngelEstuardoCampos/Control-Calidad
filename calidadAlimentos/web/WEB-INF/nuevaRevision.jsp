<%-- 
    Document   : nuevaRevision
    Created on : 24 nov. 2025, 17:57:18
    Author     : MINEDUCYT
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nueva Revisión - Sistema de Control de Calidad</title>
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
            <h1><i class="fas fa-clipboard-check me-2"></i>Nueva Revisión</h1>
        </div>
    </div>

    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-10">
                <div class="card shadow">
                    <div class="card-header bg-primary text-white">
                        <h5 class="card-title mb-0">Información de la Revisión</h5>
                    </div>
                    <div class="card-body">
                        <form action="Controlador" method="POST">
                            <input type="hidden" name="accion" value="agregarRevision">
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Producto *</label>
                                    <select class="form-control" name="producto_id" required>
                                        <option value="">Seleccionar Producto</option>
                                        <c:forEach var="producto" items="${productos}">
                                            <option value="${producto.producto_id}">${producto.nombre} - Lote: ${producto.lote}</option>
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
                                    <label class="form-label">Inspector *</label>
                                    <input type="text" class="form-control" name="inspector" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Fecha de Revisión</label>
                                    <input type="datetime-local" class="form-control" name="fecha_revision">
                                </div>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Resultado *</label>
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
                                <textarea class="form-control" name="observaciones" rows="4" placeholder="Ingrese observaciones sobre la revisión..."></textarea>
                            </div>
                            
                            <div class="d-flex justify-content-between">
                                <a href="Controlador?accion=dashboard" class="btn btn-secondary">
                                    <i class="fas fa-arrow-left me-1"></i> Cancelar
                                </a>
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-save me-1"></i> Guardar Revisión
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Inicializar fecha actual para la revisión
        document.addEventListener('DOMContentLoaded', function() {
            const now = new Date();
            now.setMinutes(now.getMinutes() - now.getTimezoneOffset());
            document.querySelector('input[name="fecha_revision"]').value = now.toISOString().slice(0, 16);
        });
    </script>
</body>
</html>