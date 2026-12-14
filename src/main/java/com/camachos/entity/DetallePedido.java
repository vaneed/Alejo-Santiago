package com.camachos.entity;
import jakarta.persistence.*;
import java.math.BigDecimal;
@Entity
@Table(name="detalle_pedido", uniqueConstraints=@UniqueConstraint(name="uq_pedido_producto",columnNames={"id_pedido","id_producto"}))
public class DetallePedido {
 @Id @GeneratedValue(strategy=GenerationType.IDENTITY) @Column(name="id_detalle")
 private Long idDetalle;
 @ManyToOne(fetch=FetchType.LAZY) @JoinColumn(name="id_pedido",nullable=false) private Pedido pedido;
 @ManyToOne(fetch=FetchType.LAZY) @JoinColumn(name="id_producto",nullable=false) private Producto producto;
 @Column(nullable=false) private Integer cantidad;
 @Column(name="precio_unitario",nullable=false,precision=10,scale=2) private BigDecimal precioUnitario;
 public Long getIdDetalle(){return idDetalle;} public void setIdDetalle(Long v){idDetalle=v;}
 public Pedido getPedido(){return pedido;} public void setPedido(Pedido v){pedido=v;}
 public Producto getProducto(){return producto;} public void setProducto(Producto v){producto=v;}
 public Integer getCantidad(){return cantidad;} public void setCantidad(Integer v){cantidad=v;}
 public BigDecimal getPrecioUnitario(){return precioUnitario;} public void setPrecioUnitario(BigDecimal v){precioUnitario=v;}
}
