/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package modelo;

import java.sql.*;
import java.util.List;

public class CompraDAO {

    // Método transaccional para procesar toda la compra de forma segura
    public boolean registrarCompra(ClienteVO cliente, List<CarritoVO> carrito) throws SQLException {
        Connection con = null;
        PreparedStatement psCompra = null;
        PreparedStatement psDetalle = null;
        PreparedStatement psStock = null;
        PreparedStatement psVerificarStock = null;
        ResultSet rs = null;

        try {
            con = Conexion.getConnection();
            // Desactivar autocommit para iniciar la transacción JDBC
            con.setAutoCommit(false);

            // 1. Verificar nuevamente el stock disponible para cada producto antes de registrar
            String sqlVerificar = "SELECT stockProducto, nomProducto FROM producto WHERE idProducto = ?";
            psVerificarStock = con.prepareStatement(sqlVerificar);

            for (CarritoVO item : carrito) {
                psVerificarStock.setInt(1, item.getIdProducto());
                rs = psVerificarStock.executeQuery();
                if (rs.next()) {
                    int stockActual = rs.getInt("stockProducto");
                    String nombreProd = rs.getString("nomProducto");
                    if (stockActual < item.getCantidad()) {
                        // Si no hay stock suficiente, lanzamos excepción para abortar la transacción
                        throw new SQLException("Stock insuficiente para el producto: " + nombreProd + " (Disponible: " + stockActual + ")");
                    }
                } else {
                    throw new SQLException("El producto con ID " + item.getIdProducto() + " no existe.");
                }
                rs.close();
            }

            // 2. Calcular el total de la compra
            double totalCompra = 0;
            for (CarritoVO item : carrito) {
                totalCompra += item.getSubtotal();
            }

            // 3. Insertar la cabecera de la compra
            String sqlCompra = "INSERT INTO compra (idCliente, fechaCompra, totalCompra) VALUES (?, CURDATE(), ?)";
            psCompra = con.prepareStatement(sqlCompra, Statement.RETURN_GENERATED_KEYS);
            psCompra.setInt(1, cliente.getId()); 
            psCompra.setDouble(2, totalCompra);
            psCompra.executeUpdate();

            // Obtener el idCompra generado automáticamente
            rs = psCompra.getGeneratedKeys();
            int idCompraGenerado = 0;
            if (rs.next()) {
                idCompraGenerado = rs.getInt(1);
            }
            rs.close();

            // 4. Insertar los detalles de la compra y descontar el stock de cada producto
            String sqlDetalle = "INSERT INTO detalleCompra (idCompra, idProducto, cantidad, precioUnitario, subtotal) VALUES (?, ?, ?, ?, ?)";
            String sqlUpdateStock = "UPDATE producto SET stockProducto = stockProducto - ? WHERE idProducto = ?";

            psDetalle = con.prepareStatement(sqlDetalle);
            psStock = con.prepareStatement(sqlUpdateStock);

            for (CarritoVO item : carrito) {
                // Insertar detalle
                psDetalle.setInt(1, idCompraGenerado);
                psDetalle.setInt(2, item.getIdProducto());
                psDetalle.setInt(3, item.getCantidad());
                psDetalle.setDouble(4, item.getPrecioProducto());
                psDetalle.setDouble(5, item.getSubtotal());
                psDetalle.executeUpdate();

                // Actualizar stock del producto
                psStock.setInt(1, item.getCantidad());
                psStock.setInt(2, item.getIdProducto());
                psStock.executeUpdate();
            }

            // 5. Si todo es exitoso, confirmamos la transacción
            con.commit();
            return true;

        } catch (SQLException e) {
            // Si ocurre cualquier error, revertimos todos los cambios
            if (con != null) {
                try {
                    con.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            throw e; 
        } finally {
            // Cerrar recursos de manera segura
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (psVerificarStock != null) psVerificarStock.close(); } catch (Exception e) {}
            try { if (psCompra != null) psCompra.close(); } catch (Exception e) {}
            try { if (psDetalle != null) psDetalle.close(); } catch (Exception e) {}
            try { if (psStock != null) psStock.close(); } catch (Exception e) {}
            try { if (con != null) { con.setAutoCommit(true); con.close(); } } catch (Exception e) {}
        }
    }
}