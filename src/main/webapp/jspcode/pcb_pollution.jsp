<%@ page import="java.sql.*" %>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/digital_vehicle_system", "root", "vamsi123");
Statement st = con.createStatement();

if(request.getParameter("approve")!=null){
  int id=Integer.parseInt(request.getParameter("approve"));
  st.executeUpdate("UPDATE pollution_certificates SET status='Approved', issue_date=CURDATE(), expiry_date=DATE_ADD(CURDATE(), INTERVAL 6 MONTH) WHERE pc_id="+id);
}
if(request.getParameter("reject")!=null){
  int id=Integer.parseInt(request.getParameter("reject"));
  st.executeUpdate("UPDATE pollution_certificates SET status='Rejected' WHERE pc_id="+id);
}
%>
<h2>Pollution Control Board - Pollution Requests</h2>
<table border="1" cellpadding="10">
<tr><th>PC ID</th><th>Vehicle No</th><th>Status</th><th>Issue Date</th><th>Expiry Date</th><th>Action</th></tr>
<%
ResultSet rs = st.executeQuery("SELECT * FROM pollution_certificates");
while(rs.next()){
%>
<tr>
<td><%=rs.getInt("pc_id")%></td>
<td><%=rs.getString("vehicle_number")%></td>
<td><%=rs.getString("status")%></td>
<td><%=rs.getString("issue_date")%></td>
<td><%=rs.getString("expiry_date")%></td>
<td><a href="pcb_pollution.jsp?approve=<%=rs.getInt("pc_id")%>">Approve</a> | <a href="pcb_pollution.jsp?reject=<%=rs.getInt("pc_id")%>">Reject</a></td>
</tr>
<% } %>
</table>