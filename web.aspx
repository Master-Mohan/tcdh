<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="web.aspx.cs" Inherits="MINI_PROJECT.T_C_D_H.web" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>TCDH - The Chennai Dancers Hub</title>

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />

    <style>

        body{
            margin:0;
            font-family:Arial;
            background:white;
            transition:0.4s;
        }

        /* DARK MODE */
        .dark-mode{
            background:#121212;
            color:white;
        }

        .dark-mode .header{
            border-bottom:1px solid #444;
        }

        .dark-mode .card h3{
            color:white;
        }

        /* HEADER */
        .header{
            display:flex;
            align-items:center;
            justify-content:space-between;
            padding:15px 20px;
            border-bottom:1px solid #ccc;
            position:relative;
        }

        /* LEFT */
        .left-buttons{
            display:flex;
            gap:10px;
        }

        .register-btn{
            background:#ff4d6d;
            border:none;
            padding:8px 14px;
            border-radius:5px;
            color:white;
            cursor:pointer;
        }

        .register-btn:hover{
            background:#ff1a40;
        }

        /* CENTER TITLE */
        .title-center{
            position:absolute;
            left:50%;
            transform:translateX(-50%);
            font-size:22px;
            color:maroon;
            font-weight:bold;
        }

        /* RIGHT SIDE */
        .right-section{
            display:flex;
            align-items:center;
            gap:15px;
        }

        .icon{
            font-size:20px;
            cursor:pointer;
            color:#333;
        }

        .icon:hover{
            color:#ff4d6d;
        }

        /* TOGGLE BUTTON */
        .toggle{
            padding:5px 10px;
            border:none;
            border-radius:5px;
            cursor:pointer;
            background:black;
            color:white;
        }

        /* LOGO */
        .logo{
            text-align:center;
            margin-top:20px;
        }

        /* GALLERY */
        .gallery{
            display:flex;
            flex-wrap:wrap;
            justify-content:center;
            gap:20px;
            margin:40px;
        }

        .card{
            width:230px;
            text-align:center;
        }

        .card img{
            width:100%;
            height:180px;
            object-fit:cover;
            border-radius:10px;
            box-shadow:0 4px 10px rgba(0,0,0,0.3);
            transition:0.3s;
        }

        .card img:hover{
            transform:scale(1.08);
        }

    </style>

    <script>
        function toggleDarkMode() {
            document.body.classList.toggle("dark-mode");
        }
    </script>

</head>

<body>

<form id="form1" runat="server">

<!-- HEADER -->
<div class="header">

    <!-- LEFT -->
    <div class="left-buttons">
        <asp:Button ID="btnRegister" runat="server" Text="Registration"
            CssClass="register-btn" PostBackUrl="~/T_C_D_H/reg.aspx" />

        <asp:Button ID="btnAbout" runat="server" Text="About"
            CssClass="register-btn" PostBackUrl="~/T_C_D_H/about.aspx" />

        <!-- CONTACT WHATSAPP -->
        <a href="https://wa.me/917092276031" target="_blank">
            <button type="button" class="register-btn">Contact</button>
        </a>
    </div>

    <!-- CENTER -->
    <div class="title-center">
        The Chennai Dancers Hub
    </div>

    <!-- RIGHT -->
    <div class="right-section">

        <!-- Instagram -->
        <a href="https://www.instagram.com/process_dance_official?igsh=NjJzYTFpeXhrNmFn" target="_blank">
            <i class="fa-brands fa-instagram icon"></i>
        </a>

        <!-- Dark Mode -->
        <button type="button" class="toggle" onclick="toggleDarkMode()">🌙</button>

    </div>

</div>

<!-- LOGO -->
<div class="logo">
    <asp:Image ID="imgLogo" runat="server"
        ImageUrl="~/T_C_D_H/TCDH.png"
        Width="180" Height="180" />
</div>

<!-- GALLERY -->
<div class="gallery">

    <div class="card">
        <img src="https://i.pinimg.com/originals/98/3b/b4/983bb4d7a8d0f2ae8b3016468cf2f498.jpg" />
        <h3>HIP HOP</h3>
    </div>

    <!-- POPPING (RESTORED) -->
    <div class="card">
        <img src= "https://tse4.mm.bing.net/th/id/OIP.4O27st77A3tfksy3DLlVHgHaEK?rs=1&pid=ImgDetMain&o=7&rm=3" />
        <h3>POPPING</h3>
    </div>

    <div class="card">
        <img src="https://static.vecteezy.com/system/resources/previews/043/343/888/large_2x/roll-dance-silhouette-illustration-vector.jpg" />
        <h3>BREAKING</h3>
    </div>

    <div class="card">
        <img src="https://img1.wsimg.com/isteam/stock/NeraeAk" />
        <h3>LOCKING</h3>
    </div>

    <div class="card">
        <img src="https://tse3.mm.bing.net/th/id/OIP.IRjW3xNWs78WN41Jd1zN4gHaFE" />
        <h3>HOUSE</h3>
    </div>

    <div class="card">
        <img src="https://i.pinimg.com/170x/b7/70/fa/b770fa80b42087bc414460ff63c45b2a.jpg" />
        <h3>LITEFEET</h3>
    </div>

</div>

</form>

</body>
</html>