/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author MINEDUCYT
 */
public class Revision {
    int revision_id;
    int producto_id;
    Integer tipofalla_id; // puede ser null
    String inspector;
    String fecha_revision;
    String resultado; // APROBADO/RECHAZADO/OBSERVADO
    String observaciones;
    int cantidad_muestra;

    public Revision() {}

    public Revision(int revision_id, int producto_id, Integer tipofalla_id, String inspector, String fecha_revision,
            String resultado, String observaciones, int cantidad_muestra) {
        this.revision_id = revision_id;
        this.producto_id = producto_id;
        this.tipofalla_id = tipofalla_id;
        this.inspector = inspector;
        this.fecha_revision = fecha_revision;
        this.resultado = resultado;
        this.observaciones = observaciones;
        this.cantidad_muestra = cantidad_muestra;
    }

    public int getRevision_id() {
        return revision_id;
    }
    public void setRevision_id(int revision_id) {
        this.revision_id = revision_id; 
    }
    public int getProducto_id() {
        return producto_id;
    }
    public void setProducto_id(int producto_id) { 
        this.producto_id = producto_id;
    }
    public Integer getTipofalla_id() {
        return tipofalla_id;
    }
    public void setTipofalla_id(Integer tipofalla_id) {
        this.tipofalla_id = tipofalla_id; 
    }
    public String getInspector() { 
        return inspector; 
    }
    public void setInspector(String inspector) { 
        this.inspector = inspector; 
    }
    public String getFecha_revision() {
        return fecha_revision;
    }
    public void setFecha_revision(String fecha_revision) { 
        this.fecha_revision = fecha_revision;
    }
    public String getResultado() { 
        return resultado; 
    }
    public void setResultado(String resultado) {
        this.resultado = resultado; 
    }
    public String getObservaciones() { 
        return observaciones; 
    }
    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }
    public int getCantidad_muestra() { 
        return cantidad_muestra;
    }
    public void setCantidad_muestra(int cantidad_muestra) { 
        this.cantidad_muestra = cantidad_muestra;
    }
}



