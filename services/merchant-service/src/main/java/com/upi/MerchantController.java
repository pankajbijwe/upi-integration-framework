package com.upi;

import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/merchants")
public class MerchantController {

 @PostMapping
 public Map<String,String> create(){

    return Map.of(
      "merchantId","MER"+System.currentTimeMillis(),
      "status","ACTIVE"
    );

 }

}
