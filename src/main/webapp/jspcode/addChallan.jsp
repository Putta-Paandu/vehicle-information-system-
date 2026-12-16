<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="dbconnection.jsp" %>
<%
if(session.getAttribute("username")==null){
%><script> window.top.location.href="r_login.jsp"; </script><% return; }
String msg="";
try{
 if(request.getParameter("submit")!=null){
  String vno=request.getParameter("vehicle_number");
  String owner=request.getParameter("owner_name");
  String viol=request.getParameter("violation_type");
  String amt=request.getParameter("fine_amount");
  String loc=request.getParameter("location");
  String status=request.getParameter("status");
  PreparedStatement ps=con.prepareStatement("INSERT INTO traffic_challans(vehicle_number, owner_name, violation_type, fine_amount, location, status, challan_date) VALUES(?,?,?,?,?,?,NOW())");
  ps.setString(1,vno); ps.setString(2,owner); ps.setString(3,viol); ps.setString(4,amt); ps.setString(5,loc); ps.setString(6,status);
  ps.executeUpdate();
  msg="Challan Added Successfully!";
 }
}catch(Exception e){ msg="Error: "+e.getMessage(); }
%>
<!DOCTYPE html>
<html><head><title>Add Challan</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<style>body{ background:#f4f6f9; } .form-box{background:white;padding:25px;border-radius:12px;box-shadow:0 4px 15px rgba(0,0,0,.08);}</style>
</head>
<body>
<div class="container mt-4"><div class="row justify-content-center"><div class="col-md-8">
<h3>Add Challan</h3>
<% if(!msg.equals("")){ %><script>alert("<%=msg%>");</script><div class="alert alert-success"><%=msg%></div><% } %>
<div class="form-box">
<form method="post">
<label>Vehicle Number</label><input type="text" name="vehicle_number" class="form-control mb-3" placeholder="KA01AB1234" required>
<label>Owner Name</label><input type="text" name="owner_name" class="form-control mb-3" placeholder="Owner Name" required>
<label>Violation Type</label>
<select name="violation_type" class="form-control mb-3" required>
<option value="Over Speeding">Over Speeding</option>
<option value="No Helmet">No Helmet</option>
<option value="Signal Jump">Signal Jump</option>
<option value="No License">No License</option>
<option value="Drunk Driving">Drunk Driving</option>
<option value="No Insurance">No Insurance</option>
<option value="Wrong Parking">Wrong Parking</option>
</select>
<label>Fine Amount</label><input type="number" name="fine_amount" class="form-control mb-3" placeholder="500" required>
<label>Location</label><input type="text" name="location" class="form-control mb-3" placeholder="MG Road, Bengaluru" required>
<label>Status</label>
<select name="status" class="form-control mb-3"><option value="Unpaid">Unpaid / Pending</option><option value="Paid">Paid</option></select>
<button type="submit" name="submit" class="btn btn-primary w-100">Add Challan</button>
<a href="ViewChallanDetails.jsp" class="btn btn-secondary w-100 mt-2">Back to Challan Info</a>
</form></div></div></div></div>
</body></html>