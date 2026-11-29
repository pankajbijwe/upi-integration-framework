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
