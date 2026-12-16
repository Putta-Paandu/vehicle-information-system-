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
if(request.getParameter("renew")!=null){
  int id=Integer.parseInt(request.getParameter("renew"));
  st.executeUpdate("UPDATE pollution_requests SET status='Approved', certificate_no='PCB"+id+"', expiry_date=DATE_ADD(CURDATE(), INTERVAL 6 MONTH) WHERE id="+id);
  msg = "Pollution Renewed Successfully! Valid for 6 Months!";
}
String filter = request.getParameter("filter");
if(filter==null) filter="All";
%>
<h2>Pollution Control Board - PCB Info</h2>
<% if(!msg.equals("")){ %><script>alert("<%=msg%>");</script><% } %>

<div style="margin:15px 0;">
<a href="pollution_apply.jsp" style="background:#007bff;color:white;padding:10px 15px;text-decoration:none;border-radius:5px;">+ Apply Pollution</a>
<a href="pcb_pollution.jsp?filter=All" style="background:#6c757d;color:white;padding:10px 15px;text-decoration:none;border-radius:5px;">All</a>
<a href="pcb_pollution.jsp?filter=Pending" style="background:orange;color:white;padding:10px 15px;text-decoration:none;border-radius:5px;">Pending</a>
<a href="pcb_pollution.jsp?filter=Approved" style="background:green;color:white;padding:10px 15px;text-decoration:none;border-radius:5px;">Approved</a>
<a href="pcb_pollution.jsp?filter=Rejected" style="background:red;color:white;padding:10px 15px;text-decoration:none;border-radius:5px;">Rejected</a>
</div>

<h3>Showing: <%=filter%> Requests</h3>
<table border="1" cellpadding="10">
<tr><th>Vehicle No</th><th>Owner</th><th>Fuel</th><th>Status</th><th>Certificate</th><th>Expiry</th><th>Action</th></tr>
<%
String sql = "SELECT * FROM pollution_requests";
if(!filter.equals("All")) sql += " WHERE status='"+filter+"'";
ResultSet rs = st.executeQuery(sql);
while(rs.next()){
%>
<tr>
<td><%=rs.getString("vehicle_number")%></td>
<td><%=rs.getString("owner_name")%></td>
<td><%=rs.getString("fuel_type")%></td>
<td><%=rs.getString("status")%></td>
<td><%=rs.getString("certificate_no")%></td>
<td><%=rs.getString("expiry_date")%></td>
<td>
<% if(rs.getString("status").equals("Pending")){ %>
<a href="pcb_pollution.jsp?approve=<%=rs.getInt("id")%>&filter=<%=filter%>">Approve</a> | <a href="pcb_pollution.jsp?reject=<%=rs.getInt("id")%>&filter=<%=filter%>">Reject</a>
<% } else if(rs.getString("status").equals("Approved")){ %>
<a href="pcb_pollution.jsp?renew=<%=rs.getInt("id")%>&filter=<%=filter%>" onclick="return confirm('Renew Pollution for 6 Months?')">Renew Pollution</a>
<% } else { %> - <% } %>
</td>
</tr>
<% } %>
</table>