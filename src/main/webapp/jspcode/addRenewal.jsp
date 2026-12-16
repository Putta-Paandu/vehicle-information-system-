<%@ page import="java.sql.*" %>
<%@ include file="dbconnection.jsp" %>
<%
String msg = "";
if(request.getParameter("submit")!=null){
  String license_number = request.getParameter("license_number");
  String renewal_type = request.getParameter("renewal_type");
  String reason = request.getParameter("reason");
  Integer owner_id = (Integer)session.getAttribute("owner_id");
  if(owner_id==null) owner_id = (Integer)session.getAttribute("user_id");

  try{
    PreparedStatement ps = con.prepareStatement("INSERT INTO license_requests(license_number, owner_id, request_type, request_date, status, remarks) VALUES(?, ?, 'Renewal', CURDATE(), 'Pending', ?)");
    ps.setString(1, license_number);
    ps.setInt(2, owner_id);
    ps.setString(3, reason);
    ps.executeUpdate();
    msg = "Renewal Request Submitted Successfully! Waiting for Approval.";
  }catch(Exception e){ msg = "Error: "+e; }
}
%>
<html><head><title>Add Renewal</title>
<style>
body{font-family:Arial;background:#f4f6f9}
.box{width:450px;margin:60px auto;background:#fff;padding:25px;border-radius:10px;box-shadow:0 0 10px #ccc}
input,select,textarea{width:100%;padding:10px;margin:8px 0;border:1px solid #ccc;border-radius:5px}
button{width:100%;padding:12px;background:#007bff;color:#fff;border:none;border-radius:5px;font-size:16px}
a{color:#007bff}
</style></head>
<body>
<div class="box">
<h2>Apply License Renewal</h2>
<p style="color:green"><%=msg%></p>
<form method="post">
License Number: <input type="text" name="license_number" required>
Renewal Type:
<select name="renewal_type">
<option>License Renewal</option>
<option>Address Change</option>
<option>License Type Change</option>
</select>
Reason: <textarea name="reason" required></textarea>
<button type="submit" name="submit">Submit Renewal</button>
</form>
<br><a href="r_home.jsp">Back to Home</a>
</div></body></html>