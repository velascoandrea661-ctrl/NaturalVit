/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package modelo;

import java.sql.Date;

public class CompraVO {
    private int idCompra;
    private int idCliente;
    private Date fechaCompra;
    private double totalCompra;

    public CompraVO() {}

    public CompraVO(int idCliente, Date fechaCompra, double totalCompra) {
        this.idCliente = idCliente;
        this.fechaCompra = fechaCompra;
        this.totalCompra = totalCompra;
    }

    public int getIdCompra() { return idCompra; }
    public void setIdCompra(int idCompra) { this.idCompra = idCompra; }

    public int getIdCliente() { return idCliente; }
    public void setIdCliente(int idCliente) { this.idCliente = idCliente; }

    public Date getFechaCompra() { return fechaCompra; }
    public void setFechaCompra(Date fechaCompra) { this.fechaCompra = fechaCompra; }

    public double getTotalCompra() { return totalCompra; }
    public void setTotalCompra(double totalCompra) { this.totalCompra = totalCompra; }
}