package com.camachos.service.interfaces;
import com.camachos.dto.PedidoRequest;
import com.camachos.dto.PedidoResponse;
public interface PedidoService {
 PedidoResponse crear(PedidoRequest request);
 PedidoResponse consultar(Long idPedido);
}
