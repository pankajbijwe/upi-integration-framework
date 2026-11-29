package com.upi;

import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/auth")
public class AuthController {

 @PostMapping("/login")
 public Map<String,String> login(){

   return Map.of(
    "token",
    UUID.randomUUID().toString()
   );

 }

}
