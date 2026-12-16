<%@page import="java.sql.*"%>
<%@include file="dbconnection.jsp" %>
<%
try{
 Statement st=con.createStatement();
 st.executeUpdate("CREATE TABLE IF NOT EXISTS traffic_challans(challan_id INT AUTO_INCREMENT PRIMARY KEY, vehicle_number VARCHAR(20), owner_name VARCHAR(100), violation_type VARCHAR(100), fine_amount VARCHAR(20), location VARCHAR(100), status VARCHAR(20), challan_date DATETIME DEFAULT CURRENT_TIMESTAMP)");
 out.println("<h2>Table traffic_challans Created Successfully!</h2>");
 out.println("<a href='ViewChallanDetails.jsp'>Go to Challan Info</a>");
}catch(Exception e){ out.println("Error: "+e.getMessage()); }
%>