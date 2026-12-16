<%@ page import="java.sql.*" %>
<%@ include file="dbconnection.jsp" %>
<%
String msg = "";
int id = Integer.parseInt(request.getParameter("id"));
String license_number="", owner_id="", request_type="Renewal", status="Approved", remarks="";

if(request.getParameter("update")!=null){
  license_number = request.getParameter("license_number");
  owner_id = request.getParameter("owner_id");
  status = request.getParameter("status");
  remarks = request.getParameter("remarks");
  try{
    PreparedStatement ps = con.prepareStatement("UPDATE license_requests SET license_number=?, owner_id=?, status=?, remarks=? WHERE request_id=?");
    ps.setString(1, license_number);
    ps.setInt(2, Integer.parseInt(owner_id));
    ps.setString(3, status);
    ps.setString(4, remarks);
    ps.setInt(5, id);
    ps.executeUpdate();
    msg = "Updated Successfully!";
  }catch(Exception e){ msg = "Error: "+e; }
}

try{
  PreparedStatement ps2 = con.prepareStatement("SELECT * FROM license_requests WHERE request_id=?");
  ps2.setInt(1, id);
  ResultSet rs = ps2.executeQuery();
  if(rs.next()){
    license_number = rs.getString("license_number");
    owner_id = rs.getString("owner_id");
    request_type = rs.getString("request_type");
    status = rs.getString("status");
    remarks = rs.getString("remarks");
    if(remarks==null) remarks="";
  }
}catch(Exception e){ msg = "Error: "+e; }
%>
<html><head><title>Edit Renewal</title>
<style>
body{font-family:Arial;background:#f4f6f9}
.box{width:450px;margin:60px auto;background:#fff;padding:25px;border-radius:10px;box-shadow:0 0 10px #ccc}
input,select,textarea{width:100%;padding:10px;margin:8px 0;border:1px solid #ccc;border-radius:5px}
button{width:100%;padding:12px;background:#007bff;color:#fff;border:none;border-radius:5px;font-size:16px}
</style></head>
<body>
<div class="box">
<h2>Edit Renewal Request #<%=id%></h2>
<p style="color:green"><%=msg%></p>
<form method="post">
License Number: <input type="text" name="license_number" value="<%=license_number%>" required>
Owner ID: <input type="text" name="owner_id" value="<%=owner_id%>" required>
Status:
<select name="status">
<option <%=status.equals("Approved")?"selected":""%>>Approved</option>
<option <%=status.equals("Pending")?"selected":""%>>Pending</option>
<option <%=status.equals("Rejected")?"selected":""%>>Rejected</option>
</select>
Remarks: <textarea name="remarks"><%=remarks%></textarea>
<button type="submit" name="update">Update</button>
</form>
<br><a href="viewApprovedRenewalLicenses.jsp">Back to Approved List</a>
</div></body></html>