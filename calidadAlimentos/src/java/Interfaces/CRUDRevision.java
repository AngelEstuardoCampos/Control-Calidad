/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Interfaces;

import java.util.List;
import Modelo.Revision;
/**
 *
 * @author MINEDUCYT
 */
public interface CRUDRevision {
    public List<Revision> listar();
    public Revision obtener(int id);
    public boolean agregar(Revision r);
    public boolean editar(Revision r);
    public boolean eliminar(int id); 
}
