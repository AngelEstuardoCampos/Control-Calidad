/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ModeloDAO;

import Config.Conexion;
import Interfaces.CRUDTipoFalla;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import Modelo.TipoFalla;
/**
 *
 * @author MINEDUCYT
 */
public class TipoFallaDAO implements CRUDTipoFalla {
    Connection con;
    PreparedStatement ps;
    ResultSet rs;
    String sql;

    @Override
    public List<TipoFalla> listar() {
        List<TipoFalla> lista = new ArrayList<>();
        sql = "SELECT * FROM TipoFalla ORDER BY tipofalla_id DESC";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                TipoFalla t = new TipoFalla();
                t.setTipofalla_id(rs.getInt("tipofalla_id"));
                t.setNombre(rs.getString("nombre"));
                t.setDescripcion(rs.getString("descripcion"));
                lista.add(t);
            }
        } catch (Exception e) {
            System.out.println("Error listar tipos de falla: " + e.getMessage());
        }
        return lista;
    }

    @Override
    public TipoFalla obtener(int id) {
        TipoFalla t = new TipoFalla();
        sql = "SELECT * FROM TipoFalla WHERE tipofalla_id=?";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                t.setTipofalla_id(rs.getInt("tipofalla_id"));
                t.setNombre(rs.getString("nombre"));
                t.setDescripcion(rs.getString("descripcion"));
            }
        } catch (Exception e) {
            System.out.println("Error obtener tipo de falla: " + e.getMessage());
        }
        return t;
    }

    @Override
    public boolean agregar(TipoFalla t) {
        sql = "INSERT INTO TipoFalla(nombre, descripcion) VALUES (?,?)";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            ps.setString(1, t.getNombre());
            ps.setString(2, t.getDescripcion());
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            System.out.println("Error agregar tipo falla: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean editar(TipoFalla t) {
        sql = "UPDATE TipoFalla SET nombre=?, descripcion=? WHERE tipofalla_id=?";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            ps.setString(1, t.getNombre());
            ps.setString(2, t.getDescripcion());
            ps.setInt(3, t.getTipofalla_id());
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            System.out.println("Error editar tipo falla: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean eliminar(int id) {
        sql = "DELETE FROM TipoFalla WHERE tipofalla_id=?";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            System.out.println("Error eliminar tipo falla: " + e.getMessage());
            return false;
        }
    }
}

