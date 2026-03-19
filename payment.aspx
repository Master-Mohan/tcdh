<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="payment.aspx.cs" Inherits="MINI_PROJECT.T_C_D_H.payment" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<title>UPI Payment</title>

<style>

body{
font-family:Arial;
background:#f0f2f5;
display:flex;
justify-content:center;
align-items:center;
height:100vh;
margin:0;
}

.payment-container{
background:#fff;
padding:30px;
width:380px;
border-radius:12px;
box-shadow:0 5px 15px rgba(0,0,0,0.2);
}

h2{
text-align:center;
color:#333;
}

input{
width:100%;
padding:12px;
margin-top:10px;
border-radius:8px;
border:1px solid #ccc;
}

.pay-btn{
width:100%;
padding:14px;
background:#4285F4;
color:white;
font-size:16px;
border:none;
border-radius:8px;
cursor:pointer;
margin-top:15px;
}

.pay-btn:hover{
background:#3367d6;
}

</style>

</head>

<body>

<form id="form1" runat="server">

<div class="payment-container">

<h2>UPI Payment</h2>

<p style="text-align:center;">Amount : ₹200</p>

<asp:TextBox ID="txtUPI" runat="server" placeholder="Enter UPI ID (example@upi)"></asp:TextBox>

<asp:Button ID="btnPayUPI" runat="server" Text="Pay ₹200" CssClass="pay-btn" OnClick="btnPayUPI_Click" />

<asp:Button ID="btnConfirm" runat="server" Text="I Have Paid" CssClass="pay-btn" OnClick="btnConfirm_Click" />

</div>

</form>

</body>
</html>