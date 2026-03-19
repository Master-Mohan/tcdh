<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="about.aspx.cs" Inherits="MINI_PROJECT.T_C_D_H.about" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>About - TCDH</title>

    <style>

        body{
            margin:0;
            font-family:Arial;
            background:#f5f5f5;
        }

        .header{
            display:flex;
            justify-content:space-between;
            align-items:center;
            padding:15px 20px;
            background:white;
            border-bottom:1px solid #ccc;
        }

        .left-buttons{
            display:flex;
            gap:10px;
        }

        .btn{
            background:#ff4d6d;
            border:none;
            padding:8px 14px;
            border-radius:5px;
            color:white;
            cursor:pointer;
        }

        .btn:hover{
            background:#ff1a40;
        }

        h1{
            margin:0;
            color:maroon;
        }

        .hero{
            background:linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)),
                       url('https://images.unsplash.com/photo-1515169067865-5387ec356754');
            background-size:cover;
            background-position:center;
            text-align:center;
            padding:100px 20px;
            color:white;
        }

        .hero h2{
            font-size:45px;
            letter-spacing:2px;
            color:#ffffff;
            text-shadow:0 0 10px #ff4d6d,
                        0 0 20px #ff4d6d,
                        0 0 40px #ff1a40;
        }

        .hero p{
            font-size:18px;
            color:#ddd;
        }

        .about{
            padding:40px;
            text-align:center;
        }

        .about p{
            max-width:800px;
            margin:auto;
            font-size:18px;
        }

        .highlight{
            background:#ffe6eb;
            padding:10px;
            border-left:5px solid #ff4d6d;
            margin:10px auto;
            max-width:800px;
            font-weight:bold;
            border-radius:5px;

            /* 🔥 ANIMATION ADDED */
            animation: fadeSlide 1s ease forwards;
        }

        /* 🔥 KEYFRAMES */
        @keyframes fadeSlide {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* 🔥 DELAY EFFECT */
        .highlight:nth-child(3){
            animation-delay:0.2s;
        }
        .highlight:nth-child(4){
            animation-delay:0.4s;
        }
        .highlight:nth-child(5){
            animation-delay:0.6s;
        }

        .gallery{
            display:flex;
            flex-wrap:wrap;
            justify-content:center;
            gap:20px;
            padding:40px;
        }

        .card{
            width:220px;
            background:white;
            border-radius:10px;
            overflow:hidden;
            box-shadow:0 4px 10px rgba(0,0,0,0.2);
            transition:0.3s;
        }

        .card:hover{
            transform:scale(1.05);
        }

        .card img{
            width:100%;
            height:160px;
            object-fit:cover;
        }

        .card h3{
            text-align:center;
            padding:10px;
        }

        .footer{
            background:#111;
            color:white;
            text-align:center;
            padding:20px;
        }

    </style>
</head>

<body>

<form id="form1" runat="server">

<div class="header">

    <div class="left-buttons">

        <asp:Button runat="server" Text="Home" CssClass="btn"
            PostBackUrl="~/T_C_D_H/web.aspx" />

        <asp:Button runat="server" Text="Register" CssClass="btn"
            PostBackUrl="~/T_C_D_H/reg.aspx" />

    </div>

    <h1>TCDH</h1>

</div>

<div class="hero">
    <h2>Chennai Dancers Hub</h2>
    <p>Feel the rhythm 💃🔥</p>
</div>

<div class="about">
    <h2>About Us</h2>

    <p>
        TCDH is a dance community where dancers explore Hip Hop, Popping,
        Breaking, Locking, House and Litefeet styles. We connect, train
        and inspire dancers.
    </p>

    <div class="highlight">
        We conduct both online and offline dance classes.
    </div>

    <div class="highlight">
        We also take classes in apartments. Currently, we are conducting classes at DRA Kovilambakkam,  We also offer fitness classes for both men and women.
    </div>

    <div class="highlight">
        We are also taking classes at Saffron Heights, Old Pallavaram.
    </div>

    <p>
        Our founder has over 10+ years of experience in Western dance and Folk dance.
    </p>

</div>

<div class="gallery">

    <div class="card">
        <img src="https://i.pinimg.com/originals/98/3b/b4/983bb4d7a8d0f2ae8b3016468cf2f498.jpg" />
        <h3>HIP HOP</h3>
    </div>

    <div class="card">
        <img src="https://tse4.mm.bing.net/th/id/OIP.4O27st77A3tfksy3DLlVHgHaEK?rs=1&pid=ImgDetMain&o=7&rm=3" />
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

<div class="footer">
    <p>© 2026 Chennai Dancers Hub</p>
</div>

</form>

</body>
</html>