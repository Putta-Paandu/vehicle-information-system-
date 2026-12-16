<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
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
int total=0, pending=0, approved=0, rejected=0;
ResultSet c1 = st.executeQuery("SELECT COUNT(*) FROM pollution_requests"); if(c1.next()) total=c1.getInt(1);
ResultSet c2 = st.executeQuery("SELECT COUNT(*) FROM pollution_requests WHERE status='Pending'"); if(c2.next()) pending=c2.getInt(1);
ResultSet c3 = st.executeQuery("SELECT COUNT(*) FROM pollution_requests WHERE status='Approved'"); if(c3.next()) approved=c3.getInt(1);
ResultSet c4 = st.executeQuery("SELECT COUNT(*) FROM pollution_requests WHERE status='Rejected'"); if(c4.next()) rejected=c4.getInt(1);
%>
<style>
.pcb-box{font-family:'Segoe UI',Arial;background:#f4f6f9;padding:20px;border-radius:12px}
.pcb-title{font-size:26px;font-weight:700;color:#1a2a4a;margin:0}
.pcb-sub{color:#666;margin:5px 0 20px}
.cards{display:flex;gap:15px;flex-wrap:wrap;margin-bottom:20px}
.card-box{flex:1;min-width:180px;padding:20px;border-radius:10px;color:white;box-shadow:0 4px 12px rgba(0,0,0,.15)}
.card-box p{margin:0;font-size:16px}
.card-box h1{margin:10px 0 0;font-size:32px}
.blue{background:#0d6efd}.yellow{background:#ffc107;color:#333!important}.green{background:#198754}.red{background:#dc3545}
.pcb-tabs{display:flex;gap:10px;flex-wrap:wrap;margin-bottom:20px}
.pcb-tabs a{text-decoration:none;padding:10px 18px;border-radius:25px;font-weight:600;font-size:14px;color:#333;background:white;box-shadow:0 2px 6px rgba(0,0,0,.08)}
.pcb-tabs a.active{background:#1a2a4a;color:white}
.btn-apply{background:#0d6efd!important;color:white!important}
.card{background:white;border-radius:12px;overflow:hidden;box-shadow:0 4px 15px rgba(0,0,0,.08)}
table{width:100%;border-collapse:collapse}
th{background:#1a2a4a;color:white;padding:13px;text-align:left;font-size:14px}
td{padding:13px;border-bottom:1px solid #eee;font-size:14px}
tr:hover td{background:#f8f9ff}
.badge{padding:5px 12px;border-radius:20px;font-size:12px;font-weight:700;color:white}
.badge-Pending{background:#ff9800}.badge-Approved{background:#28a745}.badge-Rejected{background:#dc3545}
.btn{padding:7px 12px;border-radius:6px;text-decoration:none;font-weight:600;font-size:13px;color:white}
.btn-green{background:#28a745}.btn-red{background:#dc3545}.btn-blue{background:#0d6efd}
</style>
<div class="pcb-box">
<h2 class="pcb-title">Pollution Control Board - PCB Info</h2>
<p class="pcb-sub">Manage Pollution Certificates - Apply, Approve, Renew</p>
<% if(!msg.equals("")){ %><script>alert("<%=msg%>");</script><% } %>

<div class="cards">
<div class="card-box blue"><p>Total Pollution Requests</p><h1><%=total%></h1></div>
<div class="card-box yellow"><p>Pending Requests</p><h1><%=pending%></h1></div>
<div class="card-box green"><p>Approved Requests</p><h1><%=approved%></h1></div>
<div class="card-box red"><p>Rejected Requests</p><h1><%=rejected%></h1></div>
</div>

<div class="pcb-tabs">
<a href="pollution_apply.jsp" class="btn-apply">+ Apply Pollution</a>
<a href="pcb_pollution.jsp?filter=All" class="<%=filter.equals("All")?"active":""%>">All Requests</a>
<a href="pcb_pollution.jsp?filter=Pending" class="<%=filter.equals("Pending")?"active":""%>">Pending</a>
<a href="pcb_pollution.jsp?filter=Approved" class="<%=filter.equals("Approved")?"active":""%>">Approved</a>
<a href="pcb_pollution.jsp?filter=Rejected" class="<%=filter.equals("Rejected")?"active":""%>">Rejected</a>
</div>

<div class="card">
<table>
<tr><th>Vehicle No</th><th>Owner</th><th>Fuel</th><th>Status</th><th>Certificate</th><th>Expiry</th><th>Action</th></tr>
<%
String sql = "SELECT * FROM pollution_requests";
if(!filter.equals("All")) sql += " WHERE status='"+filter+"'";
ResultSet rs = st.executeQuery(sql);
while(rs.next()){
String s = rs.getString("status");
%>
<tr>
<td><b><%=rs.getString("vehicle_number")%></b></td>
<td><%=rs.getString("owner_name")%></td>
<td><%=rs.getString("fuel_type")%></td>
<td><span class="badge badge-<%=s%>"><%=s%></span></td>
<td><%=rs.getString("certificate_no")%></td>
<td><%=rs.getString("expiry_date")%></td>
<td>
<% if(s.equals("Pending")){ %>
<a class="btn btn-green" href="pcb_pollution.jsp?approve=<%=rs.getInt("id")%>&filter=<%=filter%>">Approve</a>
<a class="btn btn-red" href="pcb_pollution.jsp?reject=<%=rs.getInt("id")%>&filter=<%=filter%>">Reject</a>
<% } else if(s.equals("Approved")){ %>
<a class="btn btn-blue" href="pcb_pollution.jsp?renew=<%=rs.getInt("id")%>&filter=<%=filter%>" onclick="return confirm('Renew Pollution for 6 Months?')">Renew</a>
<% } else { %> - <% } %>
</td>
</tr>
<% } %>
</table>
</div>
</div>