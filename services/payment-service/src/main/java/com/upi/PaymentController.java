package com.upi;

import org.springframework.web.bind.annotation.*;
import java.util.*;
import java.math.BigDecimal;

@RestController
@RequestMapping("/payments")
public class PaymentController {

 private final PaymentRepository repository;

 public PaymentController(
      PaymentRepository repository){

      this.repository=repository;
 }

 @PostMapping
 public Payment create(
      @RequestBody Payment p){

      p.setTxnId(UUID.randomUUID().toString());
      p.setStatus("SUCCESS");

      return repository.save(p);
 }

 @GetMapping
 public List<Payment> list(){

      return repository.findAll();

 }

}
