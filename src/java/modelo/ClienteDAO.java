/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package modelo;
import java.sql.*;

public class ClienteDAO {
    public ClienteVO validar(String correo, String pass) {
        ClienteVO cliente = null;
        String sql = "SELECT * FROM cliente WHERE correoCliente=? AND contraseñaCliente=?";
        
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, correo);
            ps.setString(2, pass);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                cliente = new ClienteVO();
                cliente.setId(rs.getInt("idCliente"));
                cliente.setNombre(rs.getString("nomCliente"));
                cliente.setApellido(rs.getString("apeCliente"));
                cliente.setCorreo(rs.getString("correoCliente"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return cliente;
    }
}
