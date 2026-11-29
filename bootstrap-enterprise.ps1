$root="C:\Users\aiclo\Desktop\GitProjects\upi-integration-framework"

Write-Host "Generating Enterprise UPI Framework..."

# -------------------------------------------------
# SERVICES
# -------------------------------------------------

$services=@(
"auth-service",
"merchant-service",
"payment-service",
"qr-service"
)

foreach($service in $services)
{
    $base="$root\services\$service"

    New-Item -ItemType Directory -Force -Path $base | Out-Null
    New-Item -ItemType Directory -Force -Path "$base\src\main\java\com\upi" | Out-Null
    New-Item -ItemType Directory -Force -Path "$base\src\main\resources" | Out-Null

    # -------------------------
    # POM.XML
    # -------------------------

@"
<project xmlns="http://maven.apache.org/POM/4.0.0">

<modelVersion>4.0.0</modelVersion>

<parent>
 <groupId>org.springframework.boot</groupId>
 <artifactId>spring-boot-starter-parent</artifactId>
 <version>3.3.5</version>
</parent>

<groupId>com.upi</groupId>
<artifactId>$service</artifactId>
<version>1.0.0</version>

<properties>
 <java.version>21</java.version>
</properties>

<dependencies>

 <dependency>
  <groupId>org.springframework.boot</groupId>
  <artifactId>spring-boot-starter-web</artifactId>
 </dependency>

 <dependency>
  <groupId>org.springframework.boot</groupId>
  <artifactId>spring-boot-starter-data-jpa</artifactId>
 </dependency>

 <dependency>
  <groupId>org.springframework.boot</groupId>
  <artifactId>spring-boot-starter-security</artifactId>
 </dependency>

 <dependency>
  <groupId>org.postgresql</groupId>
  <artifactId>postgresql</artifactId>
 </dependency>

 <dependency>
  <groupId>org.springdoc</groupId>
  <artifactId>springdoc-openapi-starter-webmvc-ui</artifactId>
  <version>2.6.0</version>
 </dependency>

</dependencies>

<build>
 <plugins>
  <plugin>
   <groupId>org.springframework.boot</groupId>
   <artifactId>spring-boot-maven-plugin</artifactId>
  </plugin>
 </plugins>
</build>

</project>
"@ | Set-Content "$base\pom.xml"

    # -------------------------
    # APPLICATION.YML
    # -------------------------

@"
spring:

  datasource:
    url: jdbc:postgresql://postgres:5432/upi
    username: upi
    password: upi123

  jpa:
    hibernate:
      ddl-auto: update

server:
  port: 8080

springdoc:
  swagger-ui:
    path: /swagger
"@ | Set-Content "$base\src\main\resources\application.yml"

    # -------------------------
    # APP
    # -------------------------

$appName=($service.Replace("-service",""))

$class=($appName.Substring(0,1).ToUpper()+$appName.Substring(1))

@"
package com.upi;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class ${class}Application {

 public static void main(String[] args){

   SpringApplication.run(${class}Application.class,args);

 }

}
"@ | Set-Content "$base\src\main\java\com\upi\${class}Application.java"

    # -------------------------
    # HEALTH API
    # -------------------------

@"
package com.upi;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HealthController {

 @GetMapping("/health")
 public String health(){

    return "$service-UP";

 }

}
"@ | Set-Content "$base\src\main\java\com\upi\HealthController.java"

    # -------------------------
    # DOCKERFILE
    # -------------------------

@"
FROM eclipse-temurin:21-jre

WORKDIR /app

COPY target/*.jar app.jar

ENTRYPOINT ["java","-jar","app.jar"]
"@ | Set-Content "$base\Dockerfile"
}

# -------------------------------------------------
# PAYMENT SERVICE
# -------------------------------------------------

$payment="$root\services\payment-service\src\main\java\com\upi"

@"
package com.upi;

import jakarta.persistence.*;
import java.math.BigDecimal;

@Entity
public class Payment {

 @Id
 @GeneratedValue(strategy = GenerationType.IDENTITY)
 private Long id;

 private String txnId;

 private BigDecimal amount;

 private String status;

 public Long getId(){ return id; }
 public void setId(Long id){ this.id=id; }

 public String getTxnId(){ return txnId; }
 public void setTxnId(String txnId){ this.txnId=txnId; }

 public BigDecimal getAmount(){ return amount; }
 public void setAmount(BigDecimal amount){ this.amount=amount; }

 public String getStatus(){ return status; }
 public void setStatus(String status){ this.status=status; }

}
"@ | Set-Content "$payment\Payment.java"

@"
package com.upi;

import org.springframework.data.jpa.repository.JpaRepository;

public interface PaymentRepository
extends JpaRepository<Payment,Long>{
}
"@ | Set-Content "$payment\PaymentRepository.java"

@"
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
"@ | Set-Content "$payment\PaymentController.java"

# -------------------------------------------------
# MERCHANT SERVICE
# -------------------------------------------------

$merchant="$root\services\merchant-service\src\main\java\com\upi"

@"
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
"@ | Set-Content "$merchant\MerchantController.java"

# -------------------------------------------------
# AUTH SERVICE
# -------------------------------------------------

$auth="$root\services\auth-service\src\main\java\com\upi"

@"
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
"@ | Set-Content "$auth\AuthController.java"

# -------------------------------------------------
# QR SERVICE
# -------------------------------------------------

$qr="$root\services\qr-service\src\main\java\com\upi"

@"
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
"@ | Set-Content "$qr\QrController.java"

# -------------------------------------------------
# COMPOSE
# -------------------------------------------------

@"
version: '3.9'

services:

 postgres:
   image: postgres:16
   environment:
     POSTGRES_DB: upi
     POSTGRES_USER: upi
     POSTGRES_PASSWORD: upi123
   ports:
    - "5432:5432"

 auth-service:
   build: ./services/auth-service
   ports:
    - "8081:8080"

 merchant-service:
   build: ./services/merchant-service
   ports:
    - "8082:8080"

 payment-service:
   build: ./services/payment-service
   ports:
    - "8083:8080"

 qr-service:
   build: ./services/qr-service
   ports:
    - "8084:8080"

"@ | Set-Content "$root\docker-compose.yml"

# -------------------------------------------------
# BUILD SCRIPT
# -------------------------------------------------

@"
@echo off

cd services\auth-service
call mvn clean package -DskipTests

cd ..\merchant-service
call mvn clean package -DskipTests

cd ..\payment-service
call mvn clean package -DskipTests

cd ..\qr-service
call mvn clean package -DskipTests

cd ..\..

docker compose build
docker compose up -d

pause
"@ | Set-Content "$root\build-all.bat"

Write-Host ""
Write-Host "Framework generated successfully."
Write-Host ""
Write-Host "Run:"
Write-Host "build-all.bat"
Write-Host ""
Write-Host "Swagger URLs:"
Write-Host "http://localhost:8081/swagger"
Write-Host "http://localhost:8082/swagger"
Write-Host "http://localhost:8083/swagger"
Write-Host "http://localhost:8084/swagger"
Write-Host ""