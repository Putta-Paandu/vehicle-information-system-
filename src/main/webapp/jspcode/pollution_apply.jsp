<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>
<h2>Apply for Pollution Certificate</h2>
<form method="post">
Vehicle Number: <input type="text" name="vehicle_number" required><br><br>
Owner Name: <input type="text" name="owner_name" required><br><br>
Vehicle Type: <input type="text" name="vehicle_type" required><br><br>
Fuel Type: <select name="fuel_type"><option>Petrol</option><option>Diesel</option><option>CNG</option><option>Electric</option></select><br><br>
<input type="submit" name="apply" value="Apply">
</form>
<%
if(request.getParameter("apply")!=null){
  String v=request.getParameter("vehicle_number");
  String o=request.getParameter("owner_name");
  String vt=request.getParameter("vehicle_type");
  String f=request.getParameter("fuel_type");
  PreparedStatement ps = con.prepareStatement("INSERT INTO pollution_requests (vehicle_number, owner_name, vehicle_type, fuel_type, status) VALUES (?,?,?,?,'Pending')");
  ps.setString(1,v); ps.setString(2,o); ps.setString(3,vt); ps.setString(4,f);
  ps.executeUpdate();
  out.println("<h3 style='color:green'>Applied Successfully! Wait for PCB Approval</h3>");
}
%>