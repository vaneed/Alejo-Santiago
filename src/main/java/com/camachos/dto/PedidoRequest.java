package com.camachos.dto;
import com.camachos.entity.MetodoPago;
import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.util.List;
public record PedidoRequest(
 @NotBlank @Size(max=150) String nombreCompleto,
 @Positive Long documentoCliente,
 @NotBlank @Size(max=20) String telefono,
 @NotBlank @Size(max=255) String direccionEntrega,
 @NotNull MetodoPago metodoPago,
 @NotEmpty List<@Valid ItemPedidoRequest> items
) {}
