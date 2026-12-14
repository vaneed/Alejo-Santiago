package com.camachos.entity;
import jakarta.persistence.*;
import java.math.BigDecimal;
@Entity
@Table(name="productos")
public class Producto {
 @Id @GeneratedValue(strategy=GenerationType.IDENTITY) @Column(name="id_producto")
 private Long idProducto;
 @Column(nullable=false,length=150) private String nombre;
 @Column(length=255) private String descripcion;
 @Column(nullable=false,precision=10,scale=2) private BigDecimal precio;
 @Column(nullable=false) private Integer stock;
 @ManyToOne(fetch=FetchType.LAZY) @JoinColumn(name="id_categoria",nullable=false)
 private Categoria categoria;
 public Long getIdProducto(){return idProducto;} public void setIdProducto(Long v){idProducto=v;}
 public String getNombre(){return nombre;} public void setNombre(String v){nombre=v;}
 public String getDescripcion(){return descripcion;} public void setDescripcion(String v){descripcion=v;}
 public BigDecimal getPrecio(){return precio;} public void setPrecio(BigDecimal v){precio=v;}
 public Integer getStock(){return stock;} public void setStock(Integer v){stock=v;}
 public Categoria getCategoria(){return categoria;} public void setCategoria(Categoria v){categoria=v;}
}
