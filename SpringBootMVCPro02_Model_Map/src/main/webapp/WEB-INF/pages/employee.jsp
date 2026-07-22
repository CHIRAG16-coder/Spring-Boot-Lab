<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Dashboard</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(-45deg,#6a11cb,#2575fc,#00c9ff,#92fe9d);
    background-size:400% 400%;
    animation:gradientBG 10s ease infinite;
    overflow:hidden;
}

/* Animated Background */
@keyframes gradientBG{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

/* Floating Circles */
body::before,
body::after{
    content:'';
    position:absolute;
    width:250px;
    height:250px;
    border-radius:50%;
    background:rgba(255,255,255,0.15);
    animation:float 6s ease-in-out infinite;
}

body::before{
    top:-60px;
    left:-70px;
}

body::after{
    bottom:-80px;
    right:-60px;
    animation-delay:3s;
}

@keyframes float{
    0%,100%{
        transform:translateY(0);
    }
    50%{
        transform:translateY(30px);
    }
}

/* Glass Card */
.card{
    width:520px;
    padding:40px;
    border-radius:25px;
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(15px);
    border:1px solid rgba(255,255,255,.3);
    box-shadow:0 15px 35px rgba(0,0,0,.35);
    animation:popup 1s ease;
    transition:.4s;
}

.card:hover{
    transform:translateY(-8px) scale(1.02);
    box-shadow:0 20px 45px rgba(0,0,0,.5);
}

@keyframes popup{
    from{
        transform:scale(.6);
        opacity:0;
    }
    to{
        transform:scale(1);
        opacity:1;
    }
}

/* Heading */
.title{
    text-align:center;
    color:white;
    font-size:36px;
    margin-bottom:10px;
    text-shadow:0 0 15px cyan;
    animation:glow 2s infinite alternate;
}

@keyframes glow{
    from{
        text-shadow:0 0 10px #00e5ff;
    }
    to{
        text-shadow:0 0 25px #00e5ff,
                    0 0 40px #00e5ff;
    }
}

.subtitle{
    text-align:center;
    color:#ffe600;
    margin-bottom:35px;
    font-size:28px;
}

/* Details */
.info{
    font-size:20px;
    color:white;
}

.row{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:14px 18px;
    margin-bottom:18px;
    border-radius:15px;
    background:rgba(255,255,255,.12);
    transition:.3s;
}

.row:hover{
    background:rgba(255,255,255,.25);
    transform:translateX(10px);
}

.label{
    font-weight:bold;
    color:#FFD700;
}

.value{
    color:white;
    font-weight:600;
}

/* Button */
.btn{
    margin-top:25px;
    width:100%;
    padding:15px;
    border:none;
    border-radius:40px;
    font-size:20px;
    cursor:pointer;
    color:white;
    background:linear-gradient(45deg,#ff512f,#dd2476);
    transition:.4s;
}

.btn:hover{
    transform:scale(1.05);
    box-shadow:0 0 25px #ff4081;
}
</style>

</head>
<body>

<div class="card">

    <h1 class="title">👨‍💼 Employee Dashboard</h1>

    <h2 class="subtitle">Employee Details</h2>

    <div class="info">

        <div class="row">
            <span class="label">🆔 Employee ID</span>
            <span class="value">${id}</span>
        </div>

        <div class="row">
            <span class="label">👤 Employee Name</span>
            <span class="value">${name}</span>
        </div>

        <div class="row">
            <span class="label">🏢 Department</span>
            <span class="value">${department}</span>
        </div>

        <div class="row">
            <span class="label">💰 Salary</span>
            <span class="value">₹ ${salary}</span>
        </div>

    </div>

    <button class="btn">✨ View Employee ✨</button>

</div>

</body>
</html>