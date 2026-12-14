package com.camachos.entity;
import jakarta.persistence.*;
import org.hibernate.annotations.CreationTimestamp;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
@Entity
@Table(name="pedido")
public class Pedido {
 @Id @GeneratedValue(strategy=GenerationType.IDENTITY) @Column(name="id_pedido")
 private Long idPedido;
 @Column(name="nombre_completo",nullable=false,length=150) private String nombreCompleto;
 @Column(name="documento_cliente") private Long documentoCliente;
 @Column(nullable=false,length=20) private String telefono;
 @Column(name="direccion_entrega",nullable=false,length=255) private String direccionEntrega;
 @CreationTimestamp @Column(nullable=false,updatable=false) private LocalDateTime fecha;
 @Enumerated(EnumType.STRING) @Column(nullable=false,length=20) private EstadoPedido estado=EstadoPedido.RECIBIDO;
 @Enumerated(EnumType.STRING) @Column(name="metodo_pago",nullable=false,length=20) private MetodoPago metodoPago;
 @Column(nullable=false,precision=12,scale=2) private BigDecimal total=BigDecimal.ZERO;
 @OneToMany(mappedBy="pedido",cascade=CascadeType.ALL,orphanRemoval=true)
 private List<DetallePedido> detalles=new ArrayList<>();
 public Long getIdPedido(){return idPedido;} public void setIdPedido(Long v){idPedido=v;}
 public String getNombreCompleto(){return nombreCompleto;} public void setNombreCompleto(String v){nombreCompleto=v;}
 public Long getDocumentoCliente(){return documentoCliente;} public void setDocumentoCliente(Long v){documentoCliente=v;}
 public String getTelefono(){return telefono;} public void setTelefono(String v){telefono=v;}
 public String getDireccionEntrega(){return direccionEntrega;} public void setDireccionEntrega(String v){direccionEntrega=v;}
 public LocalDateTime getFecha(){return fecha;} public void setFecha(LocalDateTime v){fecha=v;}
 public EstadoPedido getEstado(){return estado;} public void setEstado(EstadoPedido v){estado=v;}
 public MetodoPago getMetodoPago(){return metodoPago;} public void setMetodoPago(MetodoPago v){metodoPago=v;}
 public BigDecimal getTotal(){return total;} public void setTotal(BigDecimal v){total=v;}
 public List<DetallePedido> getDetalles(){return detalles;} public void setDetalles(List<DetallePedido> v){detalles=v;}
}
