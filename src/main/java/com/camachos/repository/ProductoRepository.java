package com.camachos.repository;
import com.camachos.entity.Producto;
import jakarta.persistence.LockModeType;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import java.util.List;
import java.util.Optional;
public interface ProductoRepository extends JpaRepository<Producto,Long> {
 List<Producto> findAllByOrderByCategoria_NombreAscNombreAsc();
 @Lock(LockModeType.PESSIMISTIC_WRITE)
 @Query("select p from Producto p join fetch p.categoria where p.idProducto = :id")
 Optional<Producto> findByIdForUpdate(@Param("id") Long id);
}
