/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Interfaces;

import Modelo.Usuario;
import java.util.List;
/**
 *
 * @author MINEDUCYT
 */
public interface CRUDUsuario {
    public Usuario login(String username, String password);
    public List<Usuario> listar();
    public Usuario obtener(int id);
    public boolean agregar(Usuario usuario);
    public boolean editar(Usuario usuario);
    public boolean eliminar(int id);
}