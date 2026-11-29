import React,{useState} from "react";
import {
 PieChart,
 Pie,
 Cell,
 Tooltip
} from "recharts";

export default function App(){

 const [amount,setAmount] = useState("");
 const [qr,setQr] = useState("");

 const merchant = {
   id:"MER001",
   name:"ABC Retail Store",
   vpa:"abcretail@upi"
 };

 const generateQR=()=>{

   const qrString =
   `upi://pay?pa=${merchant.vpa}&am=${amount}`;

   setQr(qrString);
 };

 const txns = [

 {
   id:"TXN1001",
   amount:500,
   status:"SUCCESS",
   date:"29-Nov"
 },

 {
   id:"TXN1002",
   amount:1200,
   status:"SUCCESS",
   date:"29-Nov"
 },

 {
   id:"TXN1003",
   amount:300,
   status:"SUCCESS",
   date:"28-Nov"
 }

 ];

 const settlements=[

 {
   date:"29-Nov",
   amount:5000,
   status:"Completed"
 },

 {
   date:"28-Nov",
   amount:7500,
   status:"Completed"
 }

 ];

 const chartData=[
   {
     name:"Collected",
     value:80000
   },
   {
     name:"Pending",
     value:5000
   }
 ];

 return(

 <div className="app">

 <div className="header">

   <div className="title">
      Merchant Dashboard
   </div>

   <div>
      Merchant ID:
      <strong> MER001</strong>
   </div>

 </div>

 <div className="cards">

   <div className="card">
      <h3>Revenue Today</h3>
      <div className="metric">
      ₹12,450
      </div>
   </div>

   <div className="card">
      <h3>Transactions</h3>
      <div className="metric">
      148
      </div>
   </div>

   <div className="card">
      <h3>Settlement Due</h3>
      <div className="metric">
      ₹5,000
      </div>
   </div>

   <div className="card">
      <h3>Wallet Balance</h3>
      <div className="metric">
      ₹82,500
      </div>
   </div>

 </div>

 <div className="section">

   <h2>Merchant Profile</h2>

   <p>
   Name: {merchant.name}
   </p>

   <p>
   VPA: {merchant.vpa}
   </p>

   <p>
   Status: ACTIVE
   </p>

 </div>

 <div className="section">

   <h2>Dynamic QR Generator</h2>

   <input
     placeholder="Enter Amount"
     value={amount}
     onChange={
      e=>setAmount(e.target.value)
     }
   />

   <button onClick={generateQR}>
      Generate QR
   </button>

   {
    qr &&
    <div className="qr-box">
      {qr}
    </div>
   }

 </div>

 <div className="section">

   <h2>Revenue Breakdown</h2>

   <PieChart
    width={500}
    height={300}
   >

   <Pie
    data={chartData}
    outerRadius={100}
    dataKey="value"
   >

    <Cell fill="#0D6EFD"/>
    <Cell fill="#FFC107"/>

   </Pie>

   <Tooltip/>

   </PieChart>

 </div>

 <div className="section">

   <h2>Transaction History</h2>

   <table>

    <thead>
     <tr>
      <th>Txn ID</th>
      <th>Amount</th>
      <th>Status</th>
      <th>Date</th>
     </tr>
    </thead>

    <tbody>

    {
      txns.map(t=>(
        <tr key={t.id}>
          <td>{t.id}</td>
          <td>₹{t.amount}</td>
          <td>{t.status}</td>
          <td>{t.date}</td>
        </tr>
      ))
    }

    </tbody>

   </table>

 </div>

 <div className="section">

   <h2>Settlement History</h2>

   <table>

    <thead>
     <tr>
      <th>Date</th>
      <th>Amount</th>
      <th>Status</th>
     </tr>
    </thead>

    <tbody>

    {
      settlements.map(
      s=>(
       <tr key={s.date}>
        <td>{s.date}</td>
        <td>₹{s.amount}</td>
        <td>{s.status}</td>
       </tr>
      ))
    }

    </tbody>

   </table>

 </div>

 <div className="section">

   <h2>API Keys</h2>

   <div className="api-key">
      sk_live_merchant_1234567890
   </div>

 </div>

 </div>

 );

}