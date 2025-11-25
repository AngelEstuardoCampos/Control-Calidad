/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Interfaces;

import java.util.List;
import Modelo.Producto;
/**
 *
 * @author MINEDUCYT
 */
public interface  CRUDProducto {
    public List<Producto> listar();
    public Producto obtener(int id);
    public boolean agregar(Producto p);
    public boolean editar(Producto p);
    public boolean eliminar(int id);
}
