<%@ page import="java.sql.*" %>
<%
// ONLY POLLUTION DATA
int total=0, approved=0, pending=0, rejected=0, feedback=0;
try{
 Class.forName("com.mysql.cj.jdbc.Driver");
 Connection con = DriverManager.getConnection("jdbc:mysql://"+System.getenv("DB_HOST")+":"+System.getenv("DB_PORT")+"/"+System.getenv("DB_NAME"), System.getenv("DB_USER"), System.getenv("DB_PASS"));
 Statement st = con.createStatement();
 ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM pcrequests");
 if(rs.next()) total=rs.getInt(1);
 rs = st.executeQuery("SELECT COUNT(*) FROM pcrequests WHERE status='Approved'");
 if(rs.next()) approved=rs.getInt(1);
 rs = st.executeQuery("SELECT COUNT(*) FROM pcrequests WHERE status='Pending'");
 if(rs.next()) pending=rs.getInt(1);
 rs = st.executeQuery("SELECT COUNT(*) FROM pcrequests WHERE status='Rejected'");
 if(rs.next()) rejected=rs.getInt(1);
 rs = st.executeQuery("SELECT COUNT(*) FROM feedback");
 if(rs.next()) feedback=rs.getInt(1);
 con.close();
}catch(Exception e){}
%>
<html><head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>body{background:#0a2a6b;color:white} .box{background:white;color:black;border-radius:15px;padding:20px} .stat{background:#e8f0ff;border-radius:10px;padding:15px;text-align:center}</style>
</head>
<body>
<div class="container mt-3">
<h2> Pollution Control Board - Dashboard</h2>
<p>Only Pollution Details | Year Wise Dashboard</p>

<div class="row">
<div class="col-md-3"><div class="stat"><h6>Total PC Requests</h6><h2><%=total%></h2></div></div>
<div class="col-md-3"><div class="stat"><h6> Approved</h6><h2><%=approved%></h2></div></div>
<div class="col-md-3"><div class="stat"><h6> Pending</h6><h2><%=pending%></h2></div></div>
<div class="col-md-3"><div class="stat"><h6> Rejected</h6><h2><%=rejected%></h2></div></div>
</div>

<div class="box mt-4">
<h5>Pollution Services - Only</h5>
<a href="viewPCRequests.jsp" class="btn btn-primary m-1">View PC Requests (<%=total%>)</a>
<a href="approvedPCDetails.jsp" class="btn btn-success m-1">Approved PC Details (<%=approved%>)</a>
<a href="viewFeedback.jsp" class="btn btn-warning m-1">Feedback (<%=feedback%>)</a>
</div>

<div class="box mt-3">
<h5>Consent Management</h5>
<p>Approved: <%=approved%> | Pending: <%=pending%> | Rejected: <%=rejected%></p>
<div class="progress"><div class="progress-bar" style="width:70%">Approved</div></div>
</div>
</div>
</body></html>