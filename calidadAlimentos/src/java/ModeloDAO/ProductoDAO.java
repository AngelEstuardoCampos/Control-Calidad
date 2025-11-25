/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ModeloDAO;

import Config.Conexion;
import Interfaces.CRUDProducto;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import Modelo.Producto;


/**
 *
 * @author MINEDUCYT
 */
public class ProductoDAO implements CRUDProducto {
    Connection con;
    PreparedStatement ps;
    ResultSet rs;
    String sql;

    @Override
    public List<Producto> listar() {
        List<Producto> lista = new ArrayList<>();
        sql = "SELECT * FROM Producto ORDER BY producto_id DESC";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Producto p = new Producto();
                p.setProducto_id(rs.getInt("producto_id"));
                p.setNombre(rs.getString("nombre"));
                p.setCodigo(rs.getString("codigo"));
                p.setLote(rs.getString("lote"));
                p.setFecha_produccion(rs.getString("fecha_produccion"));
                p.setFecha_vencimiento(rs.getString("fecha_vencimiento"));
                p.setProveedor(rs.getString("proveedor"));
                p.setPeso(rs.getDouble("peso"));
                p.setUnidad_medida(rs.getString("unidad_medida"));
                p.setEstado(rs.getString("estado"));
                lista.add(p);
            }
        } catch (Exception e) {
            System.out.println("Error listar productos: " + e.getMessage());
        }
        return lista;
    }

    @Override
    public Producto obtener(int id) {
        Producto p = new Producto();
        sql = "SELECT * FROM Producto WHERE producto_id=?";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                p.setProducto_id(rs.getInt("producto_id"));
                p.setNombre(rs.getString("nombre"));
                p.setCodigo(rs.getString("codigo"));
                p.setLote(rs.getString("lote"));
                p.setFecha_produccion(rs.getString("fecha_produccion"));
                p.setFecha_vencimiento(rs.getString("fecha_vencimiento"));
                p.setProveedor(rs.getString("proveedor"));
                p.setPeso(rs.getDouble("peso"));
                p.setUnidad_medida(rs.getString("unidad_medida"));
                p.setEstado(rs.getString("estado"));
            }
        } catch (Exception e) {
            System.out.println("Error obtener producto: " + e.getMessage());
        }
        return p;
    }

    @Override
    public boolean agregar(Producto p) {
        sql = "INSERT INTO Producto(nombre,codigo,lote,fecha_produccion,fecha_vencimiento,proveedor,peso,unidad_medida,estado) VALUES (?,?,?,?,?,?,?,?,?)";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            ps.setString(1, p.getNombre());
            ps.setString(2, p.getCodigo());
            ps.setString(3, p.getLote());
            ps.setString(4, p.getFecha_produccion());
            ps.setString(5, p.getFecha_vencimiento());
            ps.setString(6, p.getProveedor());
            ps.setDouble(7, p.getPeso());
            ps.setString(8, p.getUnidad_medida());
            ps.setString(9, p.getEstado());
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            System.out.println("Error agregar producto: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean editar(Producto p) {
        sql = "UPDATE Producto SET nombre=?, codigo=?, lote=?, fecha_produccion=?, fecha_vencimiento=?, proveedor=?, peso=?, unidad_medida=?, estado=? WHERE producto_id=?";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            ps.setString(1, p.getNombre());
            ps.setString(2, p.getCodigo());
            ps.setString(3, p.getLote());
            ps.setString(4, p.getFecha_produccion());
            ps.setString(5, p.getFecha_vencimiento());
            ps.setString(6, p.getProveedor());
            ps.setDouble(7, p.getPeso());
            ps.setString(8, p.getUnidad_medida());
            ps.setString(9, p.getEstado());
            ps.setInt(10, p.getProducto_id());
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            System.out.println("Error editar producto: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean eliminar(int id) {
        sql = "DELETE FROM Producto WHERE producto_id=?";
        try {
            con = Conexion.conectar();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            System.out.println("Error eliminar producto: " + e.getMessage());
            return false;
        }
    }
}


