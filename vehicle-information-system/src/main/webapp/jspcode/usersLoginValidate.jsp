<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@include file="dbconnection.jsp" %>

<%
String username = request.getParameter("username");
String password = request.getParameter("password");

PreparedStatement pst = null;
ResultSet rs = null;

try{

    String query = "SELECT * FROM users WHERE (username=? OR uname=? OR uid=?) AND (password=? OR upass=?)";
    pst = con.prepareStatement(query);
    pst.setString(1, username);
    pst.setString(2, username);
    pst.setString(3, username);
    pst.setString(4, password);
    pst.setString(5, password);

    rs = pst.executeQuery();

    if(rs.next()){

        // Create session
        session.setAttribute("user_id", rs.getInt("id"));
        session.setAttribute("username", rs.getString("username"));
        session.setAttribute("role", rs.getString("role"));

        // Role based redirect - trim + ignore case
        String role = rs.getString("role");
        if(role != null) role = role.trim().toUpperCase();

        if("RTO".equals(role)){
            response.sendRedirect("r_home.jsp");
        }
        else if("PCB".equals(role)){
            response.sendRedirect("pcb_home.jsp");
        }
        else if("TRAFFIC".equals(role)){
            response.sendRedirect("t_home.jsp");
        }
        else if("POLICE".equals(role)){
            response.sendRedirect("p_home.jsp");
        }
        else if("INSURANCE".equals(role)){
            response.sendRedirect("i_home.jsp");
        }
        else if("OWNER".equals(role)){
            response.sendRedirect("owner_home.jsp");
        }
        else if("USER".equals(role)){
            response.sendRedirect("owner_home.jsp");
        }
        else{
            response.sendRedirect("owner_home.jsp");
        }

    }else{
        response.sendRedirect("menu.jsp?error=1");
    }

}catch(Exception e){
    out.println("Error: "+e.getMessage());
}
finally{
    if(rs!=null) rs.close();
    if(pst!=null) pst.close();
    if(con!=null) con.close();
}
%>