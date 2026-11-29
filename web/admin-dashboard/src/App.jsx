import React,{useEffect,useState} from "react";
import axios from "axios";

import {
 PieChart,
 Pie,
 Tooltip,
 Cell
} from "recharts";

export default function App(){

 const [payments,setPayments] = useState([]);

 const loadPayments = async ()=>{

  try{

   const response =
   await axios.get(
     "http://localhost:8083/payments"
   );

   setPayments(response.data);

  }catch(error){
   console.log(error);
  }

 };

 useEffect(()=>{
   loadPayments();
 },[]);

 const generateMerchant=async()=>{

   try{

     const response =
     await axios.post(
      "http://localhost:8082/merchants"
     );

     alert(
       JSON.stringify(response.data)
     );

   }catch(err){
      alert("Merchant API Error");
   }
 };

 const generateQr=async()=>{

    try{

      const response=
      await axios.post(
       "http://localhost:8084/qr/generate"
      );

      alert(response.data.qrCode);

    }catch(err){
      alert("QR Error");
    }
 };

 const createPayment=async()=>{

   try{

      await axios.post(
      "http://localhost:8083/payments",
      {
        amount:
        Math.floor(Math.random()*1000)
      });

      loadPayments();

   }catch(err){

      alert("Payment Error");

   }

 };

 const fraudData=[
  {
    name:"Low Risk",
    value:75
  },
  {
    name:"High Risk",
    value:25
  }
 ];

 const settlementData=[
  {
   merchant:"MER001",
   collected:50000,
   settled:45000,
   pending:5000
  },
  {
   merchant:"MER002",
   collected:70000,
   settled:65000,
   pending:5000
  }
 ];

 return(

 <div className="dashboard">

   <div className="title">
     UPI Integration Framework
   </div>

   <div className="cards">

      <div className="card">
        <h3>Transactions</h3>
        <div className="metric">
          {payments.length}
        </div>
      </div>

      <div className="card">
        <h3>Merchants</h3>
        <div className="metric">24</div>
      </div>

      <div className="card">
        <h3>Today's Revenue</h3>
        <div className="metric">₹2.4L</div>
      </div>

      <div className="card">
        <h3>Fraud Alerts</h3>
        <div className="metric">3</div>
      </div>

   </div>

   <div className="section">

      <h2>
        Merchant Onboarding
      </h2>

      <button
       onClick={generateMerchant}
      >
       Create Merchant
      </button>

   </div>

   <div className="section">

    <h2>
      QR Generator
    </h2>

    <button
      onClick={generateQr}
    >
      Generate QR
    </button>

   </div>

   <div className="section">

      <h2>
       UPI Simulator
      </h2>

      <button onClick={createPayment}>
         Simulate Success Payment
      </button>

   </div>

   <div className="section">

      <h2>
      Live Transactions
      </h2>

      <button
      onClick={loadPayments}
      >
       Refresh
      </button>

      <br/><br/>

      <table>

      <thead>

       <tr>
        <th>ID</th>
        <th>Txn ID</th>
        <th>Amount</th>
        <th>Status</th>
       </tr>

      </thead>

      <tbody>

      {
        payments.map(
        p=>(

        <tr key={p.id}>
          <td>{p.id}</td>
          <td>{p.txnId}</td>
          <td>{p.amount}</td>
          <td>{p.status}</td>
        </tr>

        ))
      }

      </tbody>

      </table>

   </div>

   <div className="section">

      <h2>
      Fraud Dashboard
      </h2>

      <PieChart
       width={500}
       height={300}
      >

      <Pie
       data={fraudData}
       dataKey="value"
       outerRadius={100}
      >

      <Cell fill="#198754"/>
      <Cell fill="#DC3545"/>

      </Pie>

      <Tooltip/>

      </PieChart>

   </div>

   <div className="section">

      <h2>
       Settlement Dashboard
      </h2>

      <table>

      <thead>

      <tr>
       <th>Merchant</th>
       <th>Collected</th>
       <th>Settled</th>
       <th>Pending</th>
      </tr>

      </thead>

      <tbody>

      {
       settlementData.map(
        s=>(

         <tr key={s.merchant}>
            <td>{s.merchant}</td>
            <td>{s.collected}</td>
            <td>{s.settled}</td>
            <td>{s.pending}</td>
         </tr>

        ))
      }

      </tbody>

      </table>

   </div>

 </div>

 );

}