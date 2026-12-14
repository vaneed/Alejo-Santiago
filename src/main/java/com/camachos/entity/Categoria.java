package com.camachos.entity;
import jakarta.persistence.*;
@Entity
@Table(name="categorias")
public class Categoria {
 @Id @GeneratedValue(strategy=GenerationType.IDENTITY) @Column(name="id_categoria")
 private Long idCategoria;
 @Column(nullable=false, unique=true, length=100) private String nombre;
 @Column(length=255) private String descripcion;
 public Long getIdCategoria(){return idCategoria;} public void setIdCategoria(Long v){idCategoria=v;}
 public String getNombre(){return nombre;} public void setNombre(String v){nombre=v;}
 public String getDescripcion(){return descripcion;} public void setDescripcion(String v){descripcion=v;}
}
