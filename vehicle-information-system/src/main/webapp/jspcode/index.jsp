<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Digital Vehicle Information System | Smart Transport Portal</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<style>
body{ margin:0; padding:0; }
.home-section{
    min-height:100vh;
    background: linear-gradient(rgba(0,0,0,0.65), rgba(0,0,0,0.65)), url("vehicle-bg.jpg") center/cover no-repeat;
    display:flex; justify-content:center; align-items:center; padding:20px 0;
}
.gradient-border-box{
    position:relative; padding:3px; border-radius:26px;
    background: linear-gradient(270deg,#0d6efd,#00c6ff,#20c997,#6f42c1,#0d6efd);
    background-size:600% 600%; animation: gradientMove 7s ease infinite;
}
.content-box{
    background: rgba(255,255,255,0.18);
    backdrop-filter: blur(16px); -webkit-backdrop-filter: blur(16px);
    border-radius:22px; padding:50px 45px; color:#fff;
    box-shadow:0 25px 50px rgba(0,0,0,0.45), inset 0 1px 0 rgba(255,255,255,0.4);
    transition: transform 0.4s ease, box-shadow 0.4s ease;
}
.gradient-border-box:hover .content-box{ transform: translateY(-10px) scale(1.02); box-shadow:0 35px 70px rgba(0,0,0,0.55); }
.icon-circle{
    width:80px; height:80px; margin:0 auto; border-radius:50%;
    background: linear-gradient(135deg,#0d6efd,#0b3c5d);
    display:flex; align-items:center; justify-content:center; font-size:34px;
    box-shadow:0 15px 35px rgba(0,0,0,0.45);
}
.title{ font-size:38px; font-weight:800; margin-top:18px; }
.subtitle{ font-size:17px; line-height:1.8; color:#e5e5e5; margin-top:15px; }
.btn-primary,.btn-outline-light,.btn-dark{ border-radius:30px; }
@keyframes gradientMove{ 0%{background-position:0% 50%;} 50%{background-position:100% 50%;} 100%{background-position:0% 50%;} }
@media(max-width:768px){ .content-box{padding:30px 20px;} .title{font-size:28px;} }
</style>
</head>
<body>
<section class="home-section">
  <div class="container">
    <div class="row justify-content-center">
      <div class="col-lg-8 col-md-10">
        <div class="gradient-border-box">
          <div class="content-box text-center">
            <div class="icon-circle mb-3">🚘</div>
            <h1 class="title">Digital Vehicle Information System</h1>
            <p class="subtitle">
              A unified e-Governance platform enabling seamless information
              sharing among <strong>RTO</strong>, <strong>Vehicle Owners</strong>,
              <strong>Pollution Control Board</strong>, <strong>Insurance</strong>,
              <strong>Traffic</strong>, and <strong>Police Departments</strong>
              for secure, transparent, and efficient vehicle management.
            </p>
            <div class="mt-4 d-flex flex-wrap justify-content-center gap-2">
              <a href="menu.jsp" class="btn btn-dark btn-lg px-4">
                Get Started <i class="bi bi-arrow-right ms-2"></i>
              </a>
              <a href="adminLogin.jsp" class="btn btn-outline-light btn-lg px-4">
                Admin Login
              </a>
            </div>
            <p class="mt-4 mb-0 small text-white-50">© 2026 Digital Vehicle Information System | Developed by Vamsi</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>