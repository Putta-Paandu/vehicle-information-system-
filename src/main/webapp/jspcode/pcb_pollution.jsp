<%@ page import="java.sql.*" %>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/digital_vehicle_system", "root", "vamsi123");
Statement st = con.createStatement();

if(request.getParameter("approve")!=null){
  int id=Integer.parseInt(request.getParameter("approve"));
  st.executeUpdate("UPDATE pollution_requests SET status='Approved', certificate_no='PCB"+id+"', expiry_date=DATE_ADD(CURDATE(), INTERVAL 6 MONTH) WHERE id="+id);
}
if(request.getParameter("reject")!=null){
  int id=Integer.parseInt(request.getParameter("reject"));
  st.executeUpdate("UPDATE pollution_requests SET status='Rejected' WHERE id="+id);
}
%>
<h2>Pollution Control Board - Pollution Requests</h2>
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