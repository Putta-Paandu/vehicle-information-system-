<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@include file="dbconnection.jsp" %>
<%
if(session.getAttribute("username") == null){
%>
<script>
    window.top.location.href="r_login.jsp";
</script>
<%
    return;
}
String message="";
String alertType="";
PreparedStatement ps=null;
ResultSet rs=null;
String lid="";
try{
    Statement st = con.createStatement();
    rs = st.executeQuery("select count(*) from licenses");
    int c=0;
    if(rs.next()){ c = rs.getInt(1); }
    c++;
    lid="LID"+c;
    if(request.getParameter("submit") != null){
        String license_id = request.getParameter("license_id");
        String owner_id = request.getParameter("owner_id");
        String vehicle_number = request.getParameter("vehicle_number");
        String license_number = request.getParameter("license_number");
        String license_type = request.getParameter("license_type");
        String issue_date = request.getParameter("issue_date");
        String expiry_date = request.getParameter("expiry_date");
        String status = request.getParameter("status");
        ps = con.prepareStatement(
        "INSERT INTO licenses(license_id,owner_id,vehicle_number,license_number,license_type,issue_date,expiry_date,status) VALUES(?,?,?,?,?,?,?,?)");
        ps.setString(1, license_id);
        ps.setString(2, owner_id);
        ps.setString(3, vehicle_number);
        ps.setString(4, license_number);
        ps.setString(5, license_type);
        ps.setString(6, issue_date);
        ps.setString(7, expiry_date);
        ps.setString(8, status);
        int i = ps.executeUpdate();
        if(i>0){ message="License added successfully."; alertType="success"; }
        else{ message="License adding failed."; alertType="danger"; }
    }
}catch(Exception e){
    message="Error: "+e.getMessage();
    alertType="danger";
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add License</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<style>
body{ background: linear-gradient(to right, #eef2f7, #f8fbff); font-family: 'Segoe UI', sans-serif; }
.card{ border:none; border-radius:12px; box-shadow:0 8px 25px rgba(0,0,0,0.08); }
.card-header{ background:linear-gradient(45deg,#003366,#0056b3); color:white; font-weight:600; font-size:20px; padding:15px; }
.form-control{ border-radius:8px; border:1px solid #dcdcdc; transition:0.3s; }
.btn-custom{ background:linear-gradient(45deg,#003366,#0056b3); color:white; border-radius:30px; padding:8px 25px; }
</style>
</head>
<body>
<div class="container mt-5 mb-5">
<div class="row justify-content-center">
<div class="col-lg-10">
<div class="card">
<div class="card-header text-center"><i class="fas fa-id-card"></i> Add License Details</div>
<div class="card-body p-4">
<% if(!message.equals("")){ %>
<div class="alert alert-<%=alertType%> alert-dismissible fade show"><%=message%><button type="button" class="close" data-dismiss="alert">&times;</button></div>
<% } %>
<form method="post">
<div class="form-row">
<div class="form-group col-md-6"><label>License ID</label><input type="text" name="license_id" value="<%=lid%>" class="form-control"></div>
<div class="form-group col-md-6"><label>Owner ID</label><input type="text" name="owner_id" class="form-control" required></div>
</div>
<div class="form-row">
<div class="form-group col-md-6"><label>Vehicle Number</label><input type="text" name="vehicle_number" class="form-control" required></div>
<div class="form-group col-md-6"><label>License Number</label><input type="text" name="license_number" class="form-control" required></div>
</div>
<div class="form-row">
<div class="form-group col-md-6"><label>License Type</label><select name="license_type" class="form-control" required><option value="">--Select Type--</option><option>LMV</option><option>HMV</option><option>Two Wheeler</option></select></div>
<div class="form-group col-md-6"><label>Status</label><select name="status" class="form-control"><option value="Pending">Pending</option><option value="Approved">Approved</option></select></div>
</div>
<div class="form-row">
<div class="form-group col-md-6"><label>Issue Date</label><input type="date" name="issue_date" class="form-control" required></div>
<div class="form-group col-md-6"><label>Expiry Date</label><input type="date" name="expiry_date" class="form-control" required></div>
</div>
<div class="text-center mt-4"><button type="submit" name="submit" class="btn btn-custom"><i class="fas fa-save"></i> Create License</button></div>
</form>
</div></div></div></div></div>
<script src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
</body></html>