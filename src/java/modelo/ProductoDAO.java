/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package modelo;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductoDAO {
    public List<ProductoVO> listar() {
        List<ProductoVO> lista = new ArrayList<>();
        String sql = "SELECT * FROM producto";
        
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                ProductoVO p = new ProductoVO();
                p.setIdProducto(rs.getInt("idProducto"));
                p.setNomProducto(rs.getString("nomProducto"));
                p.setDescripProducto(rs.getString("descripProducto"));
                p.setPrecioProducto(rs.getDouble("precioProducto"));
                p.setStockProducto (rs.getInt("stockProducto"));
                p.setImagenProducto(rs.getString("imagenProducto"));
                lista.add(p);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }
    
    public ProductoVO consultar(int id) {
        ProductoVO p = null;
        String sql = "SELECT * FROM producto WHERE idProducto = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                p = new ProductoVO();
                p.setIdProducto(rs.getInt("idProducto"));
                p.setNomProducto(rs.getString("nomProducto"));
                p.setDescripProducto(rs.getString("descripProducto"));
                p.setPrecioProducto(rs.getDouble("precioProducto"));
                p.setStockProducto(rs.getInt("stockProducto"));
                p.setImagenProducto(rs.getString("imagenProducto"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return p;
    }
    
}