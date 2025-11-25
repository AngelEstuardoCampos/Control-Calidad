/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelo;

/**
 *
 * @author MINEDUCYT
 */
// Modelo/Usuario.java
public class Usuario {
     int usuario_id;
     String username;
     String password;
     String nombre;
     String email;
     String rol;
     String estado;

    // Constructores
    public Usuario() {}
    
    public Usuario(String username, String password, String nombre, String email, String rol) {
        this.username = username;
        this.password = password;
        this.nombre = nombre;
        this.email = email;
        this.rol = rol;
        this.estado = "ACTIVO";
    }

    // Getters y Setters
    public int getUsuario_id() {
        return usuario_id; 
    }
    public void setUsuario_id(int usuario_id) {
        this.usuario_id = usuario_id; 
    }
    
    public String getUsername() { 
        return username; 
    }
    public void setUsername(String username) {
        this.username = username;
    }
    
    public String getPassword() {
        return password; 
    }
    public void setPassword(String password) { 
        this.password = password;
    }
    
    public String getNombre() {
        return nombre; 
    }
    public void setNombre(String nombre) { 
        this.nombre = nombre;
    }
    
    public String getEmail() {
        return email; 
    }
    public void setEmail(String email) { 
        this.email = email; 
    }
    
    public String getRol() {
        return rol;
    }
    public void setRol(String rol) { 
        this.rol = rol; 
    }
    
    public String getEstado() { 
        return estado;
    }
    public void setEstado(String estado) { 
        this.estado = estado;
    }
}
