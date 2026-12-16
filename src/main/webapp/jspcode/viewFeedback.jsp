<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@include file="dbconnection.jsp" %>
<%
if(session.getAttribute("username")==null){
%>
<script> window.top.location.href="r_login.jsp"; </script>
<% return; }
String username = session.getAttribute("username").toString();
PreparedStatement ps=null, ps1=null;
ResultSet rs=null;
String msg="";
try{
    if(request.getParameter("submitFeedback")!=null){
        String deptForm = request.getParameter("department");
        String messageForm = request.getParameter("message");
        int ratingForm = Integer.parseInt(request.getParameter("rating"));
        ps = con.prepareStatement("INSERT INTO feedback(user_id, department, message, rating, feedback_date) VALUES(?,?,?,?,NOW())");
        ps.setString(1, username);
        ps.setString(2, deptForm);
        ps.setString(3, messageForm);
        ps.setInt(4, ratingForm);
        ps.executeUpdate();
        msg = "Feedback Submitted Successfully! Thank You!";
    }
}catch(Exception e){ msg = "Error: "+e.getMessage(); }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Feedback</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
<style>
body{ background-color:#f1f4f8; font-family:'Segoe UI',sans-serif; }
.page-header{ background-color:#0d6efd; color:white; padding:20px 30px; border-radius:8px; margin-bottom:25px; box-shadow:0 3px 10px rgba(0,0,0,0.1); }
.card{ border:none; border-radius:10px; box-shadow:0 4px 20px rgba(0,0,0,0.08); }
.table thead{ background-color:#e9ecef; }
.badge{ font-size:13px; padding:6px 10px; }
.rating i{ color:#f4c150; }
.cards{display:flex;gap:15px;flex-wrap:wrap;margin-bottom:20px}
.card-box{flex:1;min-width:180px;padding:20px;border-radius:10px;color:white;box-shadow:0 4px 12px rgba(0,0,0,.15)}
.card-box p{margin:0;font-size:16px}.card-box h1{margin:10px 0 0;font-size:32px}
.blue{background:#0d6efd}.yellow{background:#ffc107;color:#333!important}.green{background:#198754}.red{background:#dc3545}
.form-box{background:white;padding:20px;border-radius:12px;box-shadow:0 4px 15px rgba(0,0,0,.08);margin-bottom:20px}
</style>
</head>
<body>
<div class="container-fluid p-4">
<div class="page-header">
    <h4 class="mb-0"><i class="fa-solid fa-comments me-2"></i> Feedback Management</h4>
</div>
<% if(!msg.equals("")){ %><script>alert("<%=msg%>");</script><div class="alert alert-success"><%=msg%></div><% } %>

<%
int total=0, five=0, four=0, avgRating=0;
try{
 String dept0=null;
 ResultSet r0 = con.createStatement().executeQuery("select role from users where uid ='"+username+"'");
 if(r0.next()) dept0=r0.getString(1);
 ResultSet cr = con.createStatement().executeQuery("SELECT COUNT(*) FROM feedback WHERE department='"+dept0+"'");
 if(cr.next()) total=cr.getInt(1);
 ResultSet cr2 = con.createStatement().executeQuery("SELECT COUNT(*) FROM feedback WHERE department='"+dept0+"' AND rating=5");
 if(cr2.next()) five=cr2.getInt(1);
 ResultSet cr3 = con.createStatement().executeQuery("SELECT COUNT(*) FROM feedback WHERE department='"+dept0+"' AND rating>=4");
 if(cr3.next()) four=cr3.getInt(1);
}catch(Exception e){}
%>
<div class="cards">
<div class="card-box blue"><p>Total Feedback</p><h1><%=total%></h1></div>
<div class="card-box yellow"><p>5 Star Feedback</p><h1><%=five%></h1></div>
<div class="card-box green"><p>4+ Star Feedback</p><h1><%=four%></h1></div>
<div class="card-box red"><p>Your Department</p><h1 style="font-size:22px;margin-top:15px;">RTO</h1></div>
</div>

<div class="form-box">
<h5>Give Feedback</h5>
<form method="post">
<div class="row">
<div class="col-md-3"><label>Department</label>
<select name="department" class="form-control" required>
<option value="RTO">RTO</option>
<option value="PCB">PCB</option>
<option value="INSURANCE">INSURANCE</option>
<option value="TRAFFIC">TRAFFIC</option>
<option value="POLICE">POLICE</option>
</select></div>
<div class="col-md-2"><label>Rating</label>
<select name="rating" class="form-control" required>
<option value="5">5 - Excellent</option>
<option value="4">4 - Good</option>
<option value="3">3 - Average</option>
<option value="2">2 - Poor</option>
<option value="1">1 - Bad</option>
</select></div>
<div class="col-md-5"><label>Message</label>
<input type="text" name="message" class="form-control" placeholder="Write your feedback..." required></div>
<div class="col-md-2"><label>&nbsp;</label><br>
<button type="submit" name="submitFeedback" class="btn btn-primary w-100">Submit Feedback</button></div>
</div>
</form>
</div>

<div class="card"><div class="card-body p-4">
<div class="table-responsive">
<table class="table table-hover align-middle">
<thead><tr><th>ID</th><th>User</th><th>Department</th><th>Message</th><th>Rating</th><th>Date</th></tr></thead>
<tbody>
<%
try{
    String dept = null;
    String sql = "select role from users where uid ='"+username+"'";
    ps1 = con.prepareStatement(sql);
    rs = ps1.executeQuery();
    if(rs.next()) dept = rs.getString(1);
    String query="SELECT * FROM feedback WHERE department='"+dept+"' ORDER BY feedback_date DESC";
    ps=con.prepareStatement(query);
    rs=ps.executeQuery();
    while(rs.next()){
%>
<tr>
<td><%=rs.getInt("feedback_id")%></td>
<td><%=rs.getString("user_id")%></td>
<td>
<%
String dept1=rs.getString("department");
String badgeColor="secondary";
if("RTO".equals(dept1)) badgeColor="primary";
else if("PCB".equals(dept1)) badgeColor="success";
else if("INSURANCE".equals(dept1)) badgeColor="warning";
else if("TRAFFIC".equals(dept1)) badgeColor="info";
else if("POLICE".equals(dept1)) badgeColor="danger";
%>
<span class="badge bg-<%=badgeColor%>"><%=dept1%></span>
</td>
<td style="max-width:250px;"><%=rs.getString("message")%></td>
<td class="rating">
<%
int rating=rs.getInt("rating");
for(int i=1;i<=5;i++){
    if(i<=rating){ %><i class="fa-solid fa-star"></i><% } else { %><i class="fa-regular fa-star text-muted"></i><% }
}
%>
</td>
<td><%=rs.getTimestamp("feedback_date")%></td>
</tr>
<% } }catch(Exception e){ out.println("<tr><td colspan='6' class='text-danger'>Error: "+e.getMessage()+"</td></tr>"); } %>
</tbody></table>
</div></div></div></div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body></html>