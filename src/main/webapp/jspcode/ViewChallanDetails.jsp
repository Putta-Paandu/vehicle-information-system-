<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="dbconnection.jsp" %>
<%
PreparedStatement ps=null;
ResultSet rs=null;
if(session.getAttribute("username")==null){
%><script> window.top.location.href="r_login.jsp"; </script><% return; }
String message=""; String alertType="";
try{
    if(request.getParameter("delete")!=null){
        int id=Integer.parseInt(request.getParameter("delete"));
        ps=con.prepareStatement("DELETE FROM traffic_challans WHERE challan_id=?");
        ps.setInt(1,id);
        int i=ps.executeUpdate();
        if(i>0){ message="Challan deleted successfully."; alertType="success"; }
        else{ message="Deletion failed."; alertType="danger"; }
    }
}catch(Exception e){ message="Error: "+e.getMessage(); alertType="danger"; }
String filter=request.getParameter("filter");
if(filter==null) filter="All";
int total=0, paid=0, unpaid=0;
try{
 Statement cs=con.createStatement();
 ResultSet cr=cs.executeQuery("SELECT COUNT(*) FROM traffic_challans"); if(cr.next()) total=cr.getInt(1);
 ResultSet cr2=cs.executeQuery("SELECT COUNT(*) FROM traffic_challans WHERE status='Paid'"); if(cr2.next()) paid=cr2.getInt(1);
 ResultSet cr3=cs.executeQuery("SELECT COUNT(*) FROM traffic_challans WHERE status='Unpaid'"); if(cr3.next()) unpaid=cr3.getInt(1);
}catch(Exception e){}
%>
<!DOCTYPE html>
<html>
<head>
<title>Traffic Challan Details</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
<style>
body{ background:#f4f6f9; font-family:Arial; }
.page-title{ background:#dc3545; color:white; padding:15px; border-radius:8px; margin-bottom:20px; }
.card{ border-radius:10px; box-shadow:0 4px 12px rgba(0,0,0,0.1); }
.badge-paid{ background:#28a745; }
.badge-unpaid{ background:#dc3545; }
.cards{display:flex;gap:15px;flex-wrap:wrap;margin-bottom:20px}
.card-box{flex:1;min-width:180px;padding:20px;border-radius:10px;color:white;box-shadow:0 4px 12px rgba(0,0,0,.15)}
.card-box p{margin:0;font-size:16px}.card-box h1{margin:10px 0 0;font-size:32px}
.blue{background:#0d6efd}.yellow{background:#ffc107;color:#333!important}.green{background:#198754}.red{background:#dc3545}
.pcb-tabs{display:flex;gap:10px;flex-wrap:wrap;margin-bottom:20px}
.pcb-tabs a{text-decoration:none;padding:10px 18px;border-radius:25px;font-weight:600;font-size:14px;color:#333;background:white;box-shadow:0 2px 6px rgba(0,0,0,.08)}
.pcb-tabs a.active{background:#1a2a4a;color:white}
.btn-apply{background:#0d6efd!important;color:white!important}
.btn-action{ padding:5px 10px; border-radius:20px; font-size:13px; color:white; text-decoration:none; }
.btn-delete{ background:#dc3545; }
</style>
</head>
<body>
<div class="container mt-4">
<div class="page-title"><i class="bi bi-receipt"></i> Traffic Challan Details - <%=filter%></div>
<% if(!message.equals("")){ %><div class="alert alert-<%=alertType%>"><%=message%></div><% } %>
<div class="cards">
<div class="card-box blue"><p>Total Challans</p><h1><%=total%></h1></div>
<div class="card-box yellow"><p>Pending / Unpaid</p><h1><%=unpaid%></h1></div>
<div class="card-box green"><p>Paid Challans</p><h1><%=paid%></h1></div>
<div class="card-box red"><p>Active Challans</p><h1><%=unpaid%></h1></div>
</div>
<div class="pcb-tabs">
<a href="addChallan.jsp" class="btn-apply">+ Add Challan</a>
<a href="ViewChallanDetails.jsp?filter=All" class="<%=filter.equals("All")?"active":""%>">All Challans</a>
<a href="ViewChallanDetails.jsp?filter=Unpaid" class="<%=filter.equals("Unpaid")?"active":""%>">Pending Challan</a>
<a href="ViewChallanDetails.jsp?filter=Paid" class="<%=filter.equals("Paid")?"active":""%>">Paid Challan</a>
<a href="ViewChallanDetails.jsp?filter=Unpaid" class="<%=filter.equals("Active")?"active":""%>">Active Challan</a>
</div>
<div class="card"><div class="card-body">
<div class="table-responsive">
<table class="table table-bordered table-hover">
<thead class="table-light">
<tr><th>Challan ID</th><th>Vehicle Number</th><th>Owner Name</th><th>Violation</th><th>Fine Amount</th><th>Location</th><th>Challan Date</th><th>Status</th><th>Actions</th></tr>
</thead>
<tbody>
<%
try{
 String sql="SELECT * FROM traffic_challans";
 if(filter.equals("Unpaid")||filter.equals("Paid")) sql+=" WHERE status='"+filter+"'";
 sql+=" ORDER BY challan_date DESC";
 ps=con.prepareStatement(sql);
 rs=ps.executeQuery();
 boolean found=false;
 while(rs.next()){ found=true; String status=rs.getString("status");
%>
<tr>
<td><%=rs.getInt("challan_id")%></td>
<td><%=rs.getString("vehicle_number")%></td>
<td><%=rs.getString("owner_name")%></td>
<td><%=rs.getString("violation_type")%></td>
<td>Rs. <%=rs.getString("fine_amount")%></td>
<td><%=rs.getString("location")%></td>
<td><%=rs.getString("challan_date")%></td>
<td><% if("Paid".equals(status)){ %><span class="badge badge-paid"><i class="bi bi-check-circle"></i> Paid</span><% } else { %><span class="badge badge-unpaid"><i class="bi bi-exclamation-circle"></i> Unpaid</span><% } %></td>
<td><a href="ViewChallanDetails.jsp?delete=<%=rs.getInt("challan_id")%>&filter=<%=filter%>" class="btn-action btn-delete" onclick="return confirm('Delete this challan?');"><i class="bi bi-trash"></i></a></td>
</tr>
<% } if(!found){ %><tr><td colspan='9' class="text-center">No <%=filter%> challans found.</td></tr><% } %>
<% }catch(Exception e){ out.println("<tr><td colspan='9'>Error: "+e.getMessage()+"</td></tr>"); } %>
</tbody></table>
</div></div></div></div>
</body></html>