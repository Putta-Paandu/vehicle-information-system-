<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@include file="dbconnection.jsp" %>
<%
String username = request.getParameter("username");
String password = request.getParameter("password");
PreparedStatement pst = null;
ResultSet rs = null;
try{
    String query = "SELECT * FROM users WHERE username=? AND password=?";
    pst = con.prepareStatement(query);
    pst.setString(1, username);
    pst.setString(2, password);
    rs = pst.executeQuery();
    if(rs.next()){
        session.setAttribute("user_id", rs.getInt("id"));
        session.setAttribute("username", rs.getString("username"));
        String role = rs.getString("username");
        if(role.equalsIgnoreCase("admin") || role.equalsIgnoreCase("rto")){
            session.setAttribute("role", "RTO");
            response.sendRedirect("r_home.jsp");
        } else if(role.equalsIgnoreCase("pcb")){
            session.setAttribute("role", "PCB");
            response.sendRedirect("pcb_home.jsp");
        } else if(role.equalsIgnoreCase("traffic")){
            session.setAttribute("role", "TRAFFIC");
            response.sendRedirect("t_home.jsp");
        } else if(role.equalsIgnoreCase("police")){
            session.setAttribute("role", "POLICE");
            response.sendRedirect("p_home.jsp");
        } else if(role.equalsIgnoreCase("insurance")){
            session.setAttribute("role", "INSURANCE");
            response.sendRedirect("i_home.jsp");
        } else {
            session.setAttribute("role", "OWNER");
            response.sendRedirect("owner_home.jsp");
        }
    }else{
        response.sendRedirect("menu.jsp?error=1");
    }
}catch(Exception e){
    out.println("Error: "+e.getMessage());
} finally {
    if(rs!=null) rs.close();
    if(pst!=null) pst.close();
    if(con!=null) con.close();
}
%>