package com.camachos.mapper;
import com.camachos.dto.ProductoResponse;
import com.camachos.entity.Producto;
import org.springframework.stereotype.Component;
@Component
public class ProductoMapper {
 public ProductoResponse entityToDto(Producto p) {
  return new ProductoResponse(p.getIdProducto(),p.getNombre(),p.getDescripcion(),p.getPrecio(),
   p.getStock(),p.getCategoria().getIdCategoria(),p.getCategoria().getNombre());
 }
}
