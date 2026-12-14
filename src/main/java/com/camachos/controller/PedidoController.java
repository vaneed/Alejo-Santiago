package com.camachos.controller;
import com.camachos.dto.*;
import com.camachos.service.interfaces.PedidoService;
import jakarta.validation.Valid;
import org.springframework.http.*;
import org.springframework.web.bind.annotation.*;
@RestController
@RequestMapping("/api/pedidos")
public class PedidoController {
 private final PedidoService pedidoService;
 public PedidoController(PedidoService s){pedidoService=s;}
 @PostMapping public ResponseEntity<PedidoResponse> crear(@Valid @RequestBody PedidoRequest request){
  return ResponseEntity.status(HttpStatus.CREATED).body(pedidoService.crear(request));
 }
 @GetMapping("/{id}") public ResponseEntity<PedidoResponse> consultar(@PathVariable Long id){
  return ResponseEntity.ok(pedidoService.consultar(id));
 }
}
