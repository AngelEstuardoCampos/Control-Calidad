/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ModeloDAO;

import Config.Conexion;
import Interfaces.CRUDRevision;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import Modelo.Revision;
/**
 *
 * @author MINEDUCYT
 */
public class RevisionDAO implements CRUDRevision {
    Connection con;
    PreparedStatement ps;
    ResultSet rs;
    String sql;

    @Override
    public List<Revision> listar() {
        List<Revision> lista = new ArrayList<>();
        sql = "SELECT * FROM Revision ORDER BY fecha_revision DESC";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Revision r = new Revision();
                r.setRevision_id(rs.getInt("revision_id"));
                r.setProducto_id(rs.getInt("producto_id"));
                int tf = rs.getInt("tipofalla_id");
                r.setTipofalla_id(rs.wasNull() ? null : tf);
                r.setInspector(rs.getString("inspector"));
                r.setFecha_revision(rs.getString("fecha_revision"));
                r.setResultado(rs.getString("resultado"));
                r.setObservaciones(rs.getString("observaciones"));
                r.setCantidad_muestra(rs.getInt("cantidad_muestra"));
                lista.add(r);
            }
        } catch (Exception e) {
            System.out.println("Error listar revisiones: " + e.getMessage());
        }
        return lista;
    }

    @Override
    public Revision obtener(int id) {
        Revision r = new Revision();
        sql = "SELECT * FROM Revision WHERE revision_id=?";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                r.setRevision_id(rs.getInt("revision_id"));
                r.setProducto_id(rs.getInt("producto_id"));
                int tf = rs.getInt("tipofalla_id");
                r.setTipofalla_id(rs.wasNull() ? null : tf);
                r.setInspector(rs.getString("inspector"));
                r.setFecha_revision(rs.getString("fecha_revision"));
                r.setResultado(rs.getString("resultado"));
                r.setObservaciones(rs.getString("observaciones"));
                r.setCantidad_muestra(rs.getInt("cantidad_muestra"));
            }
        } catch (Exception e) {
            System.out.println("Error obtener revision: " + e.getMessage());
        }
        return r;
    }

    @Override
    public boolean agregar(Revision r) {
        sql = "INSERT INTO Revision(producto_id, tipofalla_id, inspector, fecha_revision, resultado, observaciones, cantidad_muestra) VALUES (?,?,?,?,?,?,?)";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            ps.setInt(1, r.getProducto_id());
            if (r.getTipofalla_id() == null) ps.setNull(2, Types.INTEGER);
            else ps.setInt(2, r.getTipofalla_id());
            ps.setString(3, r.getInspector());
            ps.setString(4, r.getFecha_revision());
            ps.setString(5, r.getResultado());
            ps.setString(6, r.getObservaciones());
            ps.setInt(7, r.getCantidad_muestra());
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            System.out.println("Error agregar revision: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean editar(Revision r) {
        sql = "UPDATE Revision SET producto_id=?, tipofalla_id=?, inspector=?, fecha_revision=?, resultado=?, observaciones=?, cantidad_muestra=? WHERE revision_id=?";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            ps.setInt(1, r.getProducto_id());
            if (r.getTipofalla_id() == null) ps.setNull(2, Types.INTEGER);
            else ps.setInt(2, r.getTipofalla_id());
            ps.setString(3, r.getInspector());
            ps.setString(4, r.getFecha_revision());
            ps.setString(5, r.getResultado());
            ps.setString(6, r.getObservaciones());
            ps.setInt(7, r.getCantidad_muestra());
            ps.setInt(8, r.getRevision_id());
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            System.out.println("Error editar revision: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean eliminar(int id) {
        sql = "DELETE FROM Revision WHERE revision_id=?";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            System.out.println("Error eliminar revision: " + e.getMessage());
            return false;
        }
    }
}

