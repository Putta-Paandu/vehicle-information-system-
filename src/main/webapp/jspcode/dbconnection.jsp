<%@ page import="java.sql.*" %>
<%
// FIX: Admin Panel uses "admin" session, RTO pages use "username" session
// If username is null but admin is there, copy admin to username - fixes white screen for ALL modules!
if(session.getAttribute("username")==null && session.getAttribute("admin")!=null){
    session.setAttribute("username", session.getAttribute("admin").toString());
}
String dbHost = System.getenv("MYSQLHOST");
if(dbHost == null) dbHost = "localhost";
String dbPort = System.getenv("MYSQLPORT");
if(dbPort == null) dbPort = "3306";
String dbName = System.getenv("MYSQLDATABASE");
if(dbName == null) dbName = "digital_vehicle_system";
String dbUser = System.getenv("MYSQLUSER");
if(dbUser == null) dbUser = "root";
String dbPassword = System.getenv("MYSQLPASSWORD");
if(dbPassword == null) dbPassword = "vamsi123";
String dbURL = "jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true&autoReconnect=true&connectTimeout=10000&socketTimeout=30000&serverTimezone=UTC";
Connection con = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(dbURL, dbUser, dbPassword);
} catch (Exception e) {
    out.println("Database Connection Error: " + e);
}
%>