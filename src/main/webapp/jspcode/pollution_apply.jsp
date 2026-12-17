<%@ page import="java.sql.*" %>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
String dbHost = System.getenv("MYSQLHOST");
String dbPort = System.getenv("MYSQLPORT");
String dbUser = System.getenv("MYSQLUSER");
String dbPass = System.getenv("MYSQLPASSWORD");
String dbName = System.getenv("MYSQLDATABASE");
if(dbHost==null){ dbHost="localhost"; dbPort="3306"; dbUser="root"; dbPass="vamsi123"; dbName="digital_vehicle_system"; }
String url = "jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName;
Connection con = DriverManager.getConnection(url, dbUser, dbPass);
String msg = "";
if(request.getParameter("apply")!=null){
  String v=request.getParameter("vehicle_number");
  String o=request.getParameter("owner_name");
  String vt=request.getParameter("vehicle_type");
  String f=request.getParameter("fuel_type");
  PreparedStatement ps = con.prepareStatement("INSERT INTO pollution_requests (vehicle_number, owner_name, vehicle_type, fuel_type, status) VALUES (?,?,?,?,'Pending')");
  ps.setString(1,v); ps.setString(2,o); ps.setString(3,vt); ps.setString(4,f);
  ps.executeUpdate();
  msg = "Applied Successfully! Your Pollution Request is Pending for PCB Approval!";
}
%>
<% if(!msg.equals("")){ %>
<script>alert("<%=msg%>"); window.location="pollution_apply.jsp";</script>
<% } %>
<h2>Apply for Pollution Certificate</h2>
<form method="post">
Select Vehicle: <select name="vehicle_number" required><option value="">-- Select Your Vehicle --</option><% ResultSet vrs = con.createStatement().executeQuery("SELECT vehicle_number, vehicle_type FROM vehicles WHERE vehicle_number IS NOT NULL AND vehicle_number != '"); while(vrs.next()){ %><option value="<%=vrs.getString("vehicle_number")%>"><%=vrs.getString("vehicle_number")%> - <%=vrs.getString("vehicle_type")%></option><% } %></select><br><br>
Owner Name: <input type="text" name="owner_name" required><br><br>
Vehicle Type: <select name="vehicle_type" required><option>Bike</option><option>Car</option><option>Auto</option><option>Truck</option><option>Bus</option><option>Others</option></select><br><br>
Fuel Type: <select name="fuel_type"><option>Petrol</option><option>Diesel</option><option>CNG</option><option>Electric</option></select><br><br>
<input type="submit" name="apply" value="Apply">
</form>

<h3 style="margin-top:20px;">My Pollution Applications - Status</h3>
<table border="1" cellpadding="10">
<tr><th>Vehicle No</th><th>Owner</th><th>Fuel</th><th>Status</th><th>Certificate No</th><th>Expiry</th></tr>
<%
ResultSet rs = con.createStatement().executeQuery("SELECT * FROM pollution_requests ORDER BY id DESC");
while(rs.next()){
  String s = rs.getString("status");
  String color = "Pending".equals(s) ? "orange" : "Approved".equals(s) ? "green" : "red";
%>
<tr>
<td><%=rs.getString("vehicle_number")%></td>
<td><%=rs.getString("owner_name")%></td>
<td><%=rs.getString("fuel_type")%></td>
<td style="color:<%=color%>;font-weight:bold;"><%=s%></td>
<td><%=rs.getString("certificate_no")==null?"-":rs.getString("certificate_no")%></td>
<td><%=rs.getString("expiry_date")==null?"-":rs.getString("expiry_date")%></td>
</tr>
<% } %>
</table>