package com.upi;

import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/qr")
public class QrController {

 @PostMapping("/generate")
 public Map<String,String> generate(){

     return Map.of(
      "qrCode",
      "upi://pay?pa=merchant@upi&am=500"
     );

 }

}
