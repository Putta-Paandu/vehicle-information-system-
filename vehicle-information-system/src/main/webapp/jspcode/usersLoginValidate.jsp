<%@ page import="java.sql.*" %>
<%@ page import="dbcon.DbConnection" %>
<%
String user = request.getParameter("username");
String pass = request.getParameter("password");
Connection con = DbConnection.getConnection();
PreparedStatement ps = con.prepareStatement(
  "SELECT * FROM users WHERE (username=? OR uname=? OR uid=?) AND password=?");
ps.setString(1,user); ps.setString(2,user); ps.setString(3,user);
ps.setString(4,pass);
ResultSet rs = ps.executeQuery();

if(rs.next()){
  String role = rs.getString("role");
  if(role==null) role="OWNER";
  role = role.trim().toUpperCase();
  session.setAttribute("username", user);
  session.setAttribute("role", role);

  if(role.equals("PCB") || role.equals("POLLUTION")){
    response.sendRedirect("pcb_home.jsp");
  } else if(role.equals("RTO")){
    response.sendRedirect("rto_home.jsp");
  } else {
    response.sendRedirect("owner_home.jsp");
  }
} else {
  response.sendRedirect("login.jsp?msg=Invalid");
}
%>