/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Interfaces;

import java.util.List;
import Modelo.TipoFalla;
/**
 *
 * @author MINEDUCYT
 */
public interface CRUDTipoFalla {
    public List<TipoFalla> listar();
    public TipoFalla obtener(int id);
    public boolean agregar(TipoFalla t);
    public boolean editar(TipoFalla t);
    public boolean eliminar(int id);
}
