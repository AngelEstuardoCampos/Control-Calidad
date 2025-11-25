/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author MINEDUCYT
 */
public class Producto {
    int producto_id;
    String nombre;
    String codigo;
    String lote;
    String fecha_produccion;
    String fecha_vencimiento;
    String proveedor;
    double peso;
    String unidad_medida;
    String estado;

    public Producto() {}

    public Producto(int producto_id, String nombre, String codigo, String lote, String fecha_produccion,
            String fecha_vencimiento, String proveedor, double peso, String unidad_medida, String estado) {
        this.producto_id = producto_id;
        this.nombre = nombre;
        this.codigo = codigo;
        this.lote = lote;
        this.fecha_produccion = fecha_produccion;
        this.fecha_vencimiento = fecha_vencimiento;
        this.proveedor = proveedor;
        this.peso = peso;
        this.unidad_medida = unidad_medida;
        this.estado = estado;
    }

    // Getters y setters
    public int getProducto_id() {
        return producto_id;
    }
    public void setProducto_id(int producto_id) { 
        this.producto_id = producto_id; 
    }
    public String getNombre() {
        return nombre; 
    }
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }
    public String getCodigo() {
        return codigo; 
    }
    public void setCodigo(String codigo) {
        this.codigo = codigo; 
    }
    public String getLote() {
        return lote;
    }
    public void setLote(String lote) { 
        this.lote = lote; 
    }
    public String getFecha_produccion() {
        return fecha_produccion; 
    }
    public void setFecha_produccion(String fecha_produccion) { 
        this.fecha_produccion = fecha_produccion;
    }
    public String getFecha_vencimiento() {
        return fecha_vencimiento;
    }
    public void setFecha_vencimiento(String fecha_vencimiento) {
        this.fecha_vencimiento = fecha_vencimiento; }
    
    public String getProveedor() { 
        return proveedor;
    }
    public void setProveedor(String proveedor) { 
        this.proveedor = proveedor; 
    }
    public double getPeso() { 
        return peso; 
    }
    public void setPeso(double peso) {
        this.peso = peso; 
    }
    public String getUnidad_medida() { 
        return unidad_medida; 
    }
    public void setUnidad_medida(String unidad_medida) { 
        this.unidad_medida = unidad_medida; 
    }
    public String getEstado() {
        return estado; 
    }
    public void setEstado(String estado) { 
        this.estado = estado; 
    }
}



