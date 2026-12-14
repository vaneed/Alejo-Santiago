package com.camachos.dto;
import java.math.BigDecimal;
public record DetallePedidoResponse(Long idProducto,String nombreProducto,Integer cantidad,
 BigDecimal precioUnitario,BigDecimal subtotal) {}
