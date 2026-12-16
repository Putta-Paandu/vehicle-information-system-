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
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM pollution_requests ORDER BY id DESC");
%>
<div class="p-4">
<h4>Pollution Certificate</h4>
<table class="table table-bordered">
<tr><th>Vehicle No</th><th>Owner</th><th>Fuel</th><th>Status</th><th>Certificate No</th><th>Expiry</th></tr>
<% while(rs.next()){ 
String status = rs.getString("status");
String badge = "Pending".equals(status) ? "bg-warning" : "Approved".equals(status) ? "bg-success" : "bg-danger";
%>
<tr>
<td><%=rs.getString("vehicle_number")%></td>
<td><%=rs.getString("owner_name")%></td>
<td><%=rs.getString("fuel_type")%></td>
<td><span class="badge <%=badge%>"><%=status%></span></td>
<td><%=rs.getString("certificate_no")==null?"-":rs.getString("certificate_no")%></td>
<td><%=rs.getString("expiry_date")==null?"-":rs.getString("expiry_date")%></td>
</tr>
<% } %>
</table>
</div>