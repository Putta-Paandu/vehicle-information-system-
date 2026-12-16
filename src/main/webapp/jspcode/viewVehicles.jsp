<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@include file="dbconnection.jsp" %>
<%
if(session.getAttribute("username") == null){
%>
<script> window.top.location.href="r_login.jsp"; </script>
<% return; }
String message=""; String alertType="";
PreparedStatement ps=null; ResultSet rs=null;
try{
    if(request.getParameter("delete_id") != null){
        int did = Integer.parseInt(request.getParameter("delete_id"));
        ps = con.prepareStatement("DELETE FROM vehicles WHERE id=?");
        ps.setInt(1, did);
        int i = ps.executeUpdate();
        if(i>0){ message="Vehicle deleted successfully."; alertType="success"; }
        else{ message="Vehicle deletion failed."; alertType="danger"; }
    }
}catch(Exception e){ message="Error: "+e.getMessage(); alertType="danger"; }
String filter = request.getParameter("filter");
if(filter==null) filter="All";
int total=0, active=0, inactive=0;
try{
 Statement cs = con.createStatement();
 ResultSet cr = cs.executeQuery("SELECT COUNT(*) FROM vehicles"); if(cr.next()) total=cr.getInt(1);
 ResultSet cr2 = cs.executeQuery("SELECT COUNT(*) FROM vehicles WHERE status='Active'"); if(cr2.next()) active=cr2.getInt(1);
 ResultSet cr3 = cs.executeQuery("SELECT COUNT(*) FROM vehicles WHERE status='Inactive'"); if(cr3.next()) inactive=cr3.getInt(1);
}catch(Exception e){}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Vehicles</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<style>
body{ background:#f4f6f9; font-family:'Segoe UI',sans-serif; }
.card{ border:none; border-radius:12px; box-shadow:0 8px 25px rgba(0,0,0,0.08); }
.card-header{ background:linear-gradient(45deg,#003366,#0056b3); color:white; font-weight:600; font-size:20px; padding:15px; }
.table th{ background:#003366; color:white; font-size:14px; }
.btn-edit{ background:#17a2b8; color:white; border-radius:20px; padding:5px 12px; }
.btn-delete{ background:#dc3545; color:white; border-radius:20px; padding:5px 12px; }
.cards{display:flex;gap:15px;flex-wrap:wrap;margin-bottom:20px}
.card-box{flex:1;min-width:180px;padding:20px;border-radius:10px;color:white;box-shadow:0 4px 12px rgba(0,0,0,.15)}
.card-box p{margin:0;font-size:16px}.card-box h1{margin:10px 0 0;font-size:32px}
.blue{background:#0d6efd}.green{background:#198754}.red{background:#dc3545}.dark{background:#1a2a4a}
.pcb-tabs{display:flex;gap:10px;flex-wrap:wrap;margin-bottom:20px}
.pcb-tabs a{text-decoration:none;padding:10px 18px;border-radius:25px;font-weight:600;font-size:14px;color:#333;background:white;box-shadow:0 2px 6px rgba(0,0,0,.08)}
.pcb-tabs a.active{background:#1a2a4a;color:white}
</style>
</head>
<body>
<div class="container mt-4 mb-5">
<h2 style="font-weight:700;color:#1a2a4a;">Vehicle Info</h2>
<p style="color:#666;">Manage Vehicle Details - View, Edit, Delete</p>

<div class="cards">
<div class="card-box blue"><p>Total Vehicles</p><h1><%=total%></h1></div>
<div class="card-box green"><p>Active Vehicles</p><h1><%=active%></h1></div>
<div class="card-box red"><p>Inactive Vehicles</p><h1><%=inactive%></h1></div>
<div class="card-box dark"><p>Showing</p><h1><%=filter%></h1></div>
</div>

<div class="pcb-tabs">
<a href="addVehicle.jsp">+ Add Vehicle</a>
<a href="viewVehicles.jsp?filter=All" class="<%=filter.equals("All")?"active":""%>">All Vehicles</a>
<a href="viewVehicles.jsp?filter=Active" class="<%=filter.equals("Active")?"active":""%>">Active</a>
<a href="viewVehicles.jsp?filter=Inactive" class="<%=filter.equals("Inactive")?"active":""%>">Inactive</a>
</div>

<div class="row"><div class="col-lg-12"><div class="card">
<div class="card-header text-center"><i class="fas fa-car"></i> View Vehicle Details - <%=filter%></div>
<div class="card-body">
<% if(!message.equals("")){ %><div class="alert alert-<%=alertType%> alert-dismissible fade show"><%=message%><button type="button" class="close" data-dismiss="alert">&times;</button></div><% } %>
<div class="table-responsive">
<table class="table table-bordered table-hover text-center">
<thead><tr><th>ID</th><th>Vehicle ID</th><th>Owner ID</th><th>Vehicle No</th><th>Type</th><th>Brand</th><th>Model</th><th>Status</th><th>Actions</th></tr></thead>
<tbody>
<%
try{
    Statement st = con.createStatement();
    String sql = "SELECT * FROM vehicles";
    if(!filter.equals("All")) sql += " WHERE status='"+filter+"'";
    sql += " ORDER BY id DESC";
    rs = st.executeQuery(sql);
    while(rs.next()){
      String status = rs.getString("status");
      if(status==null) status="Active";
%>
<tr>
<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("vehicle_id")%></td>
<td><%=rs.getString("owner_id")%></td>
<td><%=rs.getString("vehicle_number")%></td>
<td><%=rs.getString("vehicle_type")%></td>
<td><%=rs.getString("brand")%></td>
<td><%=rs.getString("model")%></td>
<td><% if(status.equals("Active")){ %><span class="badge badge-success">Active</span><% } else { %><span class="badge badge-secondary">Inactive</span><% } %></td>
<td>
<a href="editVehicle.jsp?id=<%=rs.getInt("id")%>" class="btn btn-edit btn-sm"><i class="fas fa-edit"></i></a>
<a href="viewVehicles.jsp?delete_id=<%=rs.getInt("id")%>&filter=<%=filter%>" onclick="return confirm('Are you sure you want to delete this vehicle?');" class="btn btn-delete btn-sm"><i class="fas fa-trash"></i></a>
</td>
</tr>
<% } }catch(Exception e){ out.println("<tr><td colspan='9'>Error: "+e.getMessage()+"</td></tr>"); } %>
</tbody></table>
</div></div></div></div></div></div>
<script src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
</body></html>