package com.camachos.exception;
import org.springframework.http.*;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.converter.HttpMessageNotReadableException;
import java.time.LocalDateTime;
@RestControllerAdvice
public class GlobalExceptionHandler {
 @ExceptionHandler(ResourceNotFoundException.class)
 public ResponseEntity<ErrorResponse> notFound(ResourceNotFoundException ex){
  return response(HttpStatus.NOT_FOUND,ex.getMessage(),"RESOURCE_NOT_FOUND");
 }
 @ExceptionHandler(BusinessRuleException.class)
 public ResponseEntity<ErrorResponse> business(BusinessRuleException ex){
  return response(HttpStatus.BAD_REQUEST,ex.getMessage(),ex.getErrorCode());
 }
 @ExceptionHandler(MethodArgumentNotValidException.class)
 public ResponseEntity<ErrorResponse> validation(MethodArgumentNotValidException ex){
  String message=ex.getBindingResult().getFieldErrors().stream().findFirst()
   .map(e->e.getField()+": "+e.getDefaultMessage()).orElse("Datos de solicitud inválidos.");
  return response(HttpStatus.BAD_REQUEST,message,"VALIDATION_ERROR");
 }
 @ExceptionHandler(HttpMessageNotReadableException.class)
 public ResponseEntity<ErrorResponse> unreadable(HttpMessageNotReadableException ex){
  return response(HttpStatus.BAD_REQUEST,"Revisa los datos enviados. El método de pago debe ser EFECTIVO, TRANSFERENCIA o TARJETA.","INVALID_REQUEST");
 }
 @ExceptionHandler(Exception.class)
 public ResponseEntity<ErrorResponse> general(Exception ex){
  return response(HttpStatus.INTERNAL_SERVER_ERROR,"Ocurrió un error interno al procesar la solicitud.","INTERNAL_ERROR");
 }
 private ResponseEntity<ErrorResponse> response(HttpStatus status,String message,String code){
  return ResponseEntity.status(status).body(new ErrorResponse(LocalDateTime.now(),status.value(),message,code));
 }
}
