package com.camachos.controller;
import com.camachos.dto.ProductoResponse;
import com.camachos.service.interfaces.ProductoService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;
@RestController
@RequestMapping("/api/productos")
public class ProductoController {
 private final ProductoService productoService;
 public ProductoController(ProductoService s){productoService=s;}
 @GetMapping public ResponseEntity<List<ProductoResponse>> listar(){
  return ResponseEntity.ok(productoService.listarDisponibles());
 }
}
