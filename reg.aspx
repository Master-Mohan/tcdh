<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="reg.aspx.cs" Inherits="MINI_PROJECT.T_C_D_H.reg" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>TCDH - Registration</title>
    <style>
        body { font-family: Arial; background: #f9f2f2; display:flex; justify-content:center; align-items:center; min-height:100vh; margin:0;}
        form {background:white; padding:30px; border-radius:10px; width:380px; box-shadow:0 0 15px rgba(0,0,0,0.15);}
        h2 {text-align:center; color:maroon;}
        label {font-weight:bold; display:block; margin-top:10px;}
        input, select {width:100%; padding:8px; margin-top:5px; border-radius:5px; border:1px solid #ccc;}
        .submit-btn {margin-top:20px; width:100%; padding:10px; background:#ff4d6d; color:white; border:none; border-radius:5px; cursor:pointer;}
        .submit-btn:hover {background:#ff1a40;}
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Registration</h2>

        <label>Full Name</label>
        <asp:TextBox ID="txtName" runat="server"></asp:TextBox>

        <label>Mobile Number</label>
        <asp:TextBox ID="txtMobile" runat="server"></asp:TextBox>

        <label>Email</label>
        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"></asp:TextBox>

        <label>Age</label>
        <asp:TextBox ID="txtAge" runat="server" TextMode="Number"></asp:TextBox>

        <label>Batch</label>
       <asp:DropDownList ID="ddlBatch" runat="server">
           <asp:ListItem Text="Select" Value="" />
           <asp:ListItem Text="Toddler (3-6)" Value="Toddler"/>
           <asp:ListItem Text="Junior (7-13)" Value="Junior"/>
           <asp:ListItem Text="Senior (14-18)" Value="Senior"/>
            <asp:ListItem Text="Teens (18+)" Value="Teens"/>
             <asp:ListItem Text="Fitness batch" Value="Fitness batch" />
        </asp:DropDownList>

        <label>Registration Fee</label>
        <asp:TextBox ID="txtFee" runat="server" Text="200" ReadOnly="true"></asp:TextBox>

        <asp:Button ID="btnSubmit" runat="server" Text="Register" CssClass="submit-btn" OnClick="btnSubmit_Click"/>
    </form>
</body>
</html>