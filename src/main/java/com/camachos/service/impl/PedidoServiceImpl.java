package com.camachos.service.impl;
import com.camachos.dto.*;
import com.camachos.entity.*;
import com.camachos.exception.*;
import com.camachos.mapper.PedidoMapper;
import com.camachos.repository.*;
import com.camachos.service.interfaces.PedidoService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.math.BigDecimal;
import java.util.*;
@Service
public class PedidoServiceImpl implements PedidoService {
 private final PedidoRepository pedidoRepository;
 private final ProductoRepository productoRepository;
 private final DetallePedidoRepository detalleRepository;
 private final PedidoMapper pedidoMapper;
 public PedidoServiceImpl(PedidoRepository pr,ProductoRepository por,DetallePedidoRepository dr,PedidoMapper pm){
  pedidoRepository=pr; productoRepository=por; detalleRepository=dr; pedidoMapper=pm;
 }
 @Override @Transactional
 public PedidoResponse crear(PedidoRequest request){
  // Consolida productos repetidos para respetar uq_pedido_producto.
  Map<Long,Integer> cantidades=new LinkedHashMap<>();
  for(ItemPedidoRequest item:request.items()){
   if(item==null || item.idProducto()==null || item.cantidad()==null || item.cantidad()<1)
    throw new BusinessRuleException("Cada producto debe tener una cantidad mayor que cero.","INVALID_ORDER_ITEM");
   cantidades.merge(item.idProducto(),item.cantidad(),Math::addExact);
  }
  Pedido pedido=new Pedido();
  pedido.setNombreCompleto(request.nombreCompleto().trim());
  pedido.setDocumentoCliente(request.documentoCliente());
  pedido.setTelefono(request.telefono().trim());
  pedido.setDireccionEntrega(request.direccionEntrega().trim());
  pedido.setMetodoPago(request.metodoPago());
  pedido.setEstado(EstadoPedido.RECIBIDO);
  BigDecimal total=BigDecimal.ZERO;
  List<DetallePedido> detalles=new ArrayList<>();
  for(Map.Entry<Long,Integer> entry:cantidades.entrySet()){
   Producto producto=productoRepository.findByIdForUpdate(entry.getKey())
    .orElseThrow(()->new ResourceNotFoundException("No existe el producto con id "+entry.getKey()+"."));
   int cantidad=entry.getValue();
   if(producto.getStock()<cantidad)
    throw new BusinessRuleException("Stock insuficiente para "+producto.getNombre()+". Disponible: "+producto.getStock()+".","INSUFFICIENT_STOCK");
   BigDecimal precio=producto.getPrecio();
   total=total.add(precio.multiply(BigDecimal.valueOf(cantidad)));
   producto.setStock(producto.getStock()-cantidad);
   productoRepository.save(producto);
   DetallePedido detalle=new DetallePedido();
   detalle.setProducto(producto);
   detalle.setCantidad(cantidad);
   detalle.setPrecioUnitario(precio);
   detalles.add(detalle);
  }
  pedido.setTotal(total);
  pedido=pedidoRepository.save(pedido);
  for(DetallePedido detalle:detalles) detalle.setPedido(pedido);
  detalleRepository.saveAll(detalles);
  pedido.setDetalles(detalles);
  return pedidoMapper.entityToDto(pedido);
 }
 @Override @Transactional(readOnly=true)
 public PedidoResponse consultar(Long idPedido){
  Pedido pedido=pedidoRepository.findById(idPedido)
   .orElseThrow(()->new ResourceNotFoundException("No existe el pedido con id "+idPedido+"."));
  return pedidoMapper.entityToDto(pedido);
 }
}
