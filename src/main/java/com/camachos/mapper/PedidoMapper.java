package com.camachos.mapper;
import com.camachos.dto.*;
import com.camachos.entity.*;
import org.springframework.stereotype.Component;
import java.util.List;
@Component
public class PedidoMapper {
 public PedidoResponse entityToDto(Pedido p) {
  List<DetallePedidoResponse> detalles=p.getDetalles().stream().map(d ->
   new DetallePedidoResponse(d.getProducto().getIdProducto(),d.getProducto().getNombre(),d.getCantidad(),
    d.getPrecioUnitario(),d.getPrecioUnitario().multiply(java.math.BigDecimal.valueOf(d.getCantidad())))).toList();
  return new PedidoResponse(p.getIdPedido(),p.getNombreCompleto(),p.getTelefono(),p.getDireccionEntrega(),
   p.getFecha(),p.getEstado(),p.getMetodoPago(),p.getTotal(),detalles);
 }
}
