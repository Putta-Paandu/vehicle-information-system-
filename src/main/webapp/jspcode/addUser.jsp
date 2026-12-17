<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@include file="dbconnection.jsp" %>
<!DOCTYPE html>
<html><head><title>Add User</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
<style>
body{margin:0;font-family:'Poppins',sans-serif;background:linear-gradient(135deg,#667eea,#764ba2);min-height:100vh;}
.glass{background:rgba(255,255,255,0.18);backdrop-filter:blur(18px);border-radius:20px;border:1px solid rgba(255,255,255,0.3);padding:35px;}
.page-wrapper{padding:30px;}
.page-title{color:#fff;font-weight:600;}
label{color:#fff;font-weight:600;}
.form-control,.form-select{background:rgba(255,255,255,0.95);border-radius:12px;color:#333;}
.form-control::placeholder{color:#888;}
</style></head><body>
<%
String message="",type="";
if("POST".equalsIgnoreCase(request.getMethod())){
  try{
    PreparedStatement ps=con.prepareStatement("INSERT INTO users(full_name,username,email,mobile,password,role,city,address) VALUES(?,?,?,?,?,?,?,?)");
    ps.setString(1,request.getParameter("full_name"));
    ps.setString(2,request.getParameter("username"));
    ps.setString(3,request.getParameter("email"));
    ps.setString(4,request.getParameter("mobile"));
    ps.setString(5,request.getParameter("password"));
    ps.setString(6,request.getParameter("role"));
    ps.setString(7,request.getParameter("city"));
    ps.setString(8,request.getParameter("address"));
    ps.executeUpdate(); message="User Added Successfully!"; type="success";
  }catch(Exception e){ message="Error: "+e.getMessage(); type="danger"; }
}
%>
<div class="page-wrapper"><div class="glass">
<h4 class="page-title"><i class="fa fa-user-plus"></i> Add New User</h4>
<% if(!message.equals("")){ %><div class="alert alert-<%=type%>"><%=message%></div><% } %>
<form method="post">
<div class="row">
<div class="col-md-6 mb-3"><label>Full Name</label><input name="full_name" class="form-control" placeholder="Enter full name" required></div>
<div class="col-md-6 mb-3"><label>Username</label><input name="username" class="form-control" placeholder="Enter username" required></div>
<div class="col-md-6 mb-3"><label>Email</label><input type="email" name="email" class="form-control" placeholder="Enter email"></div>
<div class="col-md-6 mb-3"><label>Mobile</label><input name="mobile" class="form-control" placeholder="Enter mobile"></div>
<div class="col-md-6 mb-3"><label>Password</label><input name="password" class="form-control" placeholder="Enter password" required></div>
<div class="col-md-6 mb-3"><label>Role</label><select name="role" class="form-select"><option>RTO</option><option>PCB</option><option>TRAFFIC</option><option>POLICE</option><option>OWNER</option><option>INSURANCE</option><option>user</option></select></div>
<div class="col-md-6 mb-3"><label>City</label><input name="city" class="form-control" placeholder="Enter city"></div>
<div class="col-12 mb-3"><label>Address</label><textarea name="address" class="form-control" placeholder="Enter address"></textarea></div>
</div>
<button class="btn btn-light px-4"><i class="fa fa-plus"></i> Add User</button>
</form></div></div></body></html>