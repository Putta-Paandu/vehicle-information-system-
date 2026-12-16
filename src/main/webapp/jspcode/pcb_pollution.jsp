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
String msg = "";
if(request.getParameter("approve")!=null){
  int id=Integer.parseInt(request.getParameter("approve"));
  st.executeUpdate("UPDATE pollution_requests SET status='Approved', certificate_no='PCB"+id+"', expiry_date=DATE_ADD(CURDATE(), INTERVAL 6 MONTH) WHERE id="+id);
  msg = "Your Pollution Request is Approved!";
}
if(request.getParameter("reject")!=null){
  int id=Integer.parseInt(request.getParameter("reject"));
  st.executeUpdate("UPDATE pollution_requests SET status='Rejected' WHERE id="+id);
  msg = "Pollution Request is Rejected!";
}
%>
<h2>Pollution Control Board - Pollution Requests</h2>
<% if(!msg.equals("")){ %>
<script>alert("<%=msg%>");</script>
<% } %>
<table border="1" cellpadding="10">
<tr><th>Vehicle No</th><th>Owner</th><th>Fuel</th><th>Status</th><th>Certificate</th><th>Action</th></tr>
<%
ResultSet rs = st.executeQuery("SELECT * FROM pollution_requests");
while(rs.next()){
%>
<tr>
<td><%=rs.getString("vehicle_number")%></td>
<td><%=rs.getString("owner_name")%></td>
<td><%=rs.getString("fuel_type")%></td>
<td><%=rs.getString("status")%></td>
<td><%=rs.getString("certificate_no")%></td>
<td><a href="pcb_pollution.jsp?approve=<%=rs.getInt("id")%>">Approve</a> | <a href="pcb_pollution.jsp?reject=<%=rs.getInt("id")%>">Reject</a></td>
</tr>
<% } %>
</table>