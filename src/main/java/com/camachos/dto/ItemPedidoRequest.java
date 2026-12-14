package com.camachos.dto;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
public record ItemPedidoRequest(@NotNull Long idProducto,@NotNull @Min(1) Integer cantidad) {}
