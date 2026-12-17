<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@include file="dbconnection.jsp" %>
<!DOCTYPE html>
<html><head><title>Edit User</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
<style>
body{margin:0;font-family:'Poppins',sans-serif;background:linear-gradient(135deg,#667eea,#764ba2);min-height:100vh;}
.glass{background:rgba(255,255,255,0.18);backdrop-filter:blur(18px);border-radius:20px;border:1px solid rgba(255,255,255,0.3);padding:35px;}
.page-wrapper{padding:30px;}
.page-title{color:#fff;font-weight:600;}
label{color:#fff;font-weight:500;}
.form-control,.form-select{background:rgba(255,255,255,0.9);border-radius:12px;color:#333;}
select.form-control option{color:#333;}
</style></head><body>
<%
String message="",type="";
String idParam=request.getParameter("id");
int userId=0;
if(idParam!=null) try{userId=Integer.parseInt(idParam);}catch(Exception e){}
if("POST".equalsIgnoreCase(request.getMethod())){
  try{
    userId=Integer.parseInt(request.getParameter("user_id"));
    PreparedStatement ps=con.prepareStatement("UPDATE users SET full_name=?,username=?,email=?,mobile=?,role=?,address=?,city=? WHERE user_id=?");
    ps.setString(1,request.getParameter("full_name"));
    ps.setString(2,request.getParameter("username"));
    ps.setString(3,request.getParameter("email"));
    ps.setString(4,request.getParameter("mobile"));
    ps.setString(5,request.getParameter("role"));
    ps.setString(6,request.getParameter("address"));
    ps.setString(7,request.getParameter("city"));
    ps.setInt(8,userId); ps.executeUpdate();
    message="User Updated Successfully!"; type="success";
  }catch(Exception e){ message="Error: "+e.getMessage(); type="danger"; }
}
String full_name="",username="",email="",mobile="",role="",city="",address="";
try{
  PreparedStatement ps=con.prepareStatement("SELECT * FROM users WHERE user_id=?");
  ps.setInt(1,userId); ResultSet rs=ps.executeQuery();
  if(rs.next()){
    full_name=rs.getString("full_name")==null?"":rs.getString("full_name");
    username=rs.getString("username")==null?"":rs.getString("username");
    email=rs.getString("email")==null?"":rs.getString("email");
    try{mobile=rs.getString("mobile")==null?"":rs.getString("mobile");}catch(Exception e){}
    role=rs.getString("role")==null?"":rs.getString("role");
    city=rs.getString("city")==null?"":rs.getString("city");
    try{address=rs.getString("address")==null?"":rs.getString("address");}catch(Exception e){}
  } else { out.println("<h3 style='color:white;padding:30px'>User Not Found ID="+userId+"</h3>"); return; }
}catch(Exception e){ out.println("<h3 style='color:white;padding:30px'>Error: "+e.getMessage()+"</h3>"); return; }
%>
<div class="page-wrapper"><div class="glass">
<h4 class="page-title"><i class="fa fa-edit"></i> Edit User - <%=userId%></h4>
<% if(!message.equals("")){ %><div class="alert alert-<%=type%>"><%=message%></div><% } %>
<form method="post">
<input type="hidden" name="user_id" value="<%=userId%>">
<div class="row">
<div class="col-md-6 mb-3"><label>Full Name</label><input name="full_name" value="<%=full_name%>" class="form-control" required></div>
<div class="col-md-6 mb-3"><label>Username</label><input name="username" value="<%=username%>" class="form-control" required></div>
<div class="col-md-6 mb-3"><label>Email</label><input type="email" name="email" value="<%=email%>" class="form-control"></div>
<div class="col-md-6 mb-3"><label>Mobile</label><input name="mobile" value="<%=mobile%>" class="form-control"></div>
<div class="col-md-6 mb-3"><label>Role</label><select name="role" class="form-select" required>
<option value="RTO" <%=role.equals("RTO")?"selected":""%>>RTO</option>
<option value="PCB" <%=role.equals("PCB")?"selected":""%>>PCB</option>
<option value="TRAFFIC" <%=role.equals("TRAFFIC")?"selected":""%>>TRAFFIC</option>
<option value="POLICE" <%=role.equals("POLICE")?"selected":""%>>POLICE</option>
<option value="OWNER" <%=role.equals("OWNER")?"selected":""%>>OWNER</option>
<option value="INSURANCE" <%=role.equals("INSURANCE")?"selected":""%>>INSURANCE</option>
<option value="user" <%=role.equals("user")?"selected":""%>>user</option>
</select></div>
<div class="col-md-6 mb-3"><label>City</label><input name="city" value="<%=city%>" class="form-control"></div>
<div class="col-12 mb-3"><label>Address</label><textarea name="address" class="form-control"><%=address%></textarea></div>
</div>
<div class="text-end"><button class="btn btn-light px-4"><i class="fa fa-save"></i> Update User</button> <a href="manageUsers.jsp" class="btn btn-secondary">Cancel</a></div>
</form></div></div></body></html>