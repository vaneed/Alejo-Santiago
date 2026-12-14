package com.camachos.service.impl;
import com.camachos.dto.ProductoResponse;
import com.camachos.mapper.ProductoMapper;
import com.camachos.repository.ProductoRepository;
import com.camachos.service.interfaces.ProductoService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
@Service
public class ProductoServiceImpl implements ProductoService {
 private final ProductoRepository productoRepository;
 private final ProductoMapper productoMapper;
 public ProductoServiceImpl(ProductoRepository r,ProductoMapper m){productoRepository=r;productoMapper=m;}
 @Override @Transactional(readOnly=true)
 public List<ProductoResponse> listarDisponibles(){
  return productoRepository.findAllByOrderByCategoria_NombreAscNombreAsc().stream()
   .map(productoMapper::entityToDto).toList();
 }
}
