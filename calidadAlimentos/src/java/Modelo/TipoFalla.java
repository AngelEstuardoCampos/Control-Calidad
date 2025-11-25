/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author MINEDUCYT
 */
public class TipoFalla {
    int tipofalla_id;
    String nombre;
    String descripcion;

    public TipoFalla() {}

    public TipoFalla(int tipofalla_id, String nombre, String descripcion) {
        this.tipofalla_id = tipofalla_id;
        this.nombre = nombre;
        this.descripcion = descripcion;
    }

    public int getTipofalla_id() {
        return tipofalla_id;
    }
    public void setTipofalla_id(int tipofalla_id) { 
        this.tipofalla_id = tipofalla_id;
    }
    public String getNombre() { 
        return nombre; 
    }
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }
    public String getDescripcion() {
        return descripcion; 
    }
    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion; 
    }
}



