package com.camachos.dto;
import com.camachos.entity.EstadoPedido;
import com.camachos.entity.MetodoPago;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
public record PedidoResponse(Long idPedido,String nombreCompleto,String telefono,String direccionEntrega,
 LocalDateTime fecha,EstadoPedido estado,MetodoPago metodoPago,BigDecimal total,List<DetallePedidoResponse> detalles) {}
