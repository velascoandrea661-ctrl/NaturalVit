/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package modelo;

public class CarritoVO {
    private int idProducto;
    private String nomProducto;
    private double precioProducto;
    private String imagenProducto;
    private int cantidad;
    private double subtotal;

    public CarritoVO(int idProducto, String nomProducto, double precioProducto, String imagenProducto, int cantidad) {
        this.idProducto = idProducto;
        this.nomProducto = nomProducto;
        this.precioProducto = precioProducto;
        this.imagenProducto = imagenProducto;
        this.cantidad = cantidad;
        this.subtotal = precioProducto * cantidad;
    }

    // Getters y Setters
    public int getIdProducto() { return idProducto; }
    public String getNomProducto() { return nomProducto; }
    public double getPrecioProducto() {return precioProducto;}
    public String getPrecioFormateado() {java.text.NumberFormat formatoCOP = java.text.NumberFormat.getCurrencyInstance(new java.util.Locale("es", "CO")); return "COP " + formatoCOP.format(this.precioProducto);}
    public String getImagenProducto() { return imagenProducto; }
    public int getCantidad() { return cantidad; }
    
    public void setCantidad(int cantidad) {
        this.cantidad = cantidad;
        this.subtotal = this.precioProducto * cantidad;
    }
    
    public double getSubtotal() { return subtotal; }
    public String getSubtotalFormateado() {java.text.NumberFormat formatoCOP = java.text.NumberFormat.getCurrencyInstance(new java.util.Locale("es", "CO"));
        return "COP " + formatoCOP.format(this.subtotal); // Cambia 'subtotal' por el nombre de tu variable si es diferente
    }
}