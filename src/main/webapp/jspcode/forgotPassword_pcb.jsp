<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="dbconnection.jsp" %>
<%
String msg="";
try{
 if(request.getParameter("reset")!=null){
  String uid=request.getParameter("username");
  String npass=request.getParameter("newpass");
  String cpass=request.getParameter("confirmpass");
  if(!npass.equals(cpass)){
    msg="New Password and Confirm Password do not match!";
  } else {
    PreparedStatement ps=con.prepareStatement("UPDATE users SET password=? WHERE uid=?");
    ps.setString(1,npass);
    ps.setString(2,uid);
    int i=ps.executeUpdate();
    if(i>0) msg="Password Reset Successfully! Now Login with new password.";
    else msg="User ID not found! Check User ID.";
  }
 }
}catch(Exception e){ msg="Error: "+e.getMessage(); }
%>
<!DOCTYPE html>
<html><head><title>Forgot Password</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>body{ background:#f8f9fa; } .login-card{ border-radius:15px; box-shadow:0 10px 25px rgba(0,0,0,0.15); }</style>
</head>
<body>
<div class="container mt-5"><div class="row justify-content-center"><div class="col-md-5">
<div class="card login-card p-4">
<div class="text-center"><img src="images/RTO.png" width="60" style="border-radius:50px;"><h4 class="mt-2">Forgot Password</h4><p class="text-muted">Enter User ID and New Password</p></div>
<% if(!msg.equals("")){ %><div class="alert alert-info"><%=msg%></div><% } %>
<form method="post">
<label>User ID</label><input type="text" name="username" class="form-control mb-3" placeholder="Enter User ID" required>
<label>New Password</label><input type="password" name="newpass" class="form-control mb-3" placeholder="New Password" required>
<label>Confirm Password</label><input type="password" name="confirmpass" class="form-control mb-3" placeholder="Confirm Password" required>
<button type="submit" name="reset" class="btn btn-primary w-100">Reset Password</button>
<a href="pcb_login.jsp" class="btn btn-secondary w-100 mt-2">Back to Login</a>
</form></div></div></div></div>
</body></html>