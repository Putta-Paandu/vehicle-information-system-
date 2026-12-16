<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@include file="dbconnection.jsp" %>
<%
if(session.getAttribute("username") == null){
%>
<script> window.top.location.href="r_login.jsp"; </script>
<% return; }
PreparedStatement ps=null; ResultSet rs=null;
String message=""; String alertType="";
try{
    if(request.getParameter("delete")!=null){
        int id = Integer.parseInt(request.getParameter("delete"));
        ps = con.prepareStatement("DELETE FROM licenses WHERE id=?");
        ps.setInt(1,id);
        int i = ps.executeUpdate();
        if(i>0){ message="License deleted successfully."; alertType="success"; }
        else{ message="Deletion failed."; alertType="danger"; }
    }
}catch(Exception e){ message="Error: "+e.getMessage(); alertType="danger"; }
String filter = request.getParameter("filter");
if(filter==null) filter="All";
int total=0, approved=0, pending=0, rejected=0;
try{
 Statement cs = con.createStatement();
 ResultSet cr = cs.executeQuery("SELECT COUNT(*) FROM licenses"); if(cr.next()) total=cr.getInt(1);
 ResultSet cr2 = cs.executeQuery("SELECT COUNT(*) FROM licenses WHERE status='Approved'"); if(cr2.next()) approved=cr2.getInt(1);
 ResultSet cr3 = cs.executeQuery("SELECT COUNT(*) FROM licenses WHERE status='Pending'"); if(cr3.next()) pending=cr3.getInt(1);
 ResultSet cr4 = cs.executeQuery("SELECT COUNT(*) FROM licenses WHERE status='Rejected'"); if(cr4.next()) rejected=cr4.getInt(1);
}catch(Exception e){}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8"><title>License Info</title><meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<style>
body{ background:#f4f6f9; font-family:'Segoe UI',sans-serif; }
.card{ border:none; border-radius:12px; box-shadow:0 8px 25px rgba(0,0,0,0.08); }
.card-header{ background:linear-gradient(45deg,#004080,#0066cc); color:white; font-size:20px; font-weight:600; padding:15px; }
.table thead{ background:#004080; color:white; }
.badge-approved{ background:#28a745; padding:6px 10px; font-size:13px; border-radius:20px; color:white; }
.badge-pending{ background:#ff9800; padding:6px 10px; font-size:13px; border-radius:20px; color:white; }
.badge-rejected{ background:#dc3545; padding:6px 10px; font-size:13px; border-radius:20px; color:white; }
.btn-action{ padding:5px 10px; border-radius:20px; font-size:13px; }
.btn-edit{ background:#17a2b8; color:white; }
.btn-delete{ background:#dc3545; color:white; }
.cards{display:flex;gap:15px;flex-wrap:wrap;margin-bottom:20px}
.card-box{flex:1;min-width:180px;padding:20px;border-radius:10px;color:white;box-shadow:0 4px 12px rgba(0,0,0,.15)}
.card-box p{margin:0;font-size:16px}.card-box h1{margin:10px 0 0;font-size:32px}
.blue{background:#0d6efd}.yellow{background:#ffc107;color:#333!important}.green{background:#198754}.red{background:#dc3545}
.pcb-tabs{display:flex;gap:10px;flex-wrap:wrap;margin-bottom:20px}
.pcb-tabs a{text-decoration:none;padding:10px 18px;border-radius:25px;font-weight:600;font-size:14px;color:#333;background:white;box-shadow:0 2px 6px rgba(0,0,0,.08)}
.pcb-tabs a.active{background:#1a2a4a;color:white}
.btn-apply{background:#0d6efd!important;color:white!important}
</style>
</head>
<body>
<div class="container-fluid mt-4 mb-5"><div class="row justify-content-center"><div class="col-lg-11">
<h2 style="font-weight:700;color:#1a2a4a;">License Info</h2>
<p style="color:#666;">Manage License Details - View, Edit, Delete</p>
<div class="cards">
<div class="card-box blue"><p>Total Licences</p><h1><%=total%></h1></div>
<div class="card-box yellow"><p>Pending Licences</p><h1><%=pending%></h1></div>
<div class="card-box green"><p>Approved Licences</p><h1><%=approved%></h1></div>
<div class="card-box red"><p>Rejected Licences</p><h1><%=rejected%></h1></div>
</div>
<div class="pcb-tabs">
<a href="addLicense.jsp" class="btn-apply">+ Add Licence</a>
<a href="viewApprovedLicenses.jsp?filter=All" class="<%=filter.equals("All")?"active":""%>">All Licences</a>
<a href="viewApprovedLicenses.jsp?filter=Pending" class="<%=filter.equals("Pending")?"active":""%>">Pending</a>
<a href="viewApprovedLicenses.jsp?filter=Approved" class="<%=filter.equals("Approved")?"active":""%>">Approved</a>
<a href="viewApprovedLicenses.jsp?filter=Rejected" class="<%=filter.equals("Rejected")?"active":""%>">Rejected</a>
</div>
<div class="card">
<div class="card-header text-center"><i class="fas fa-id-card"></i> License Details - <%=filter%></div>
<div class="card-body">
<% if(!message.equals("")){ %><div class="alert alert-<%=alertType%> alert-dismissible fade show"><%=message%><button type="button" class="close" data-dismiss="alert">&times;</button></div><% } %>
<div class="table-responsive">
<table class="table table-bordered table-hover">
<thead><tr><th>ID</th><th>License ID</th><th>Owner ID</th><th>License Number</th><th>Type</th><th>Issue Date</th><th>Expiry Date</th><th>Status</th><th>Actions</th></tr></thead>
<tbody>
<%
try{
    String sql = "SELECT * FROM licenses";
    if(!filter.equals("All")) sql += " WHERE status='"+filter+"'";
    sql += " ORDER BY id DESC";
    ps = con.prepareStatement(sql);
    rs = ps.executeQuery();
    boolean found=false;
    while(rs.next()){
      found=true;
      String licId = rs.getString("license_id"); if(licId==null) licId="";
      String ownerId = rs.getString("owner_id"); if(ownerId==null) ownerId="";
      String licNum = rs.getString("license_number"); if(licNum==null) licNum="";
      String licType = rs.getString("license_type"); if(licType==null) licType="";
      String issue = rs.getString("issue_date"); if(issue==null) issue="";
      String expiry = rs.getString("expiry_date"); if(expiry==null) expiry="";
      String st = rs.getString("status"); if(st==null) st="Approved";
%>
<tr>
<td><%=rs.getInt("id")%></td>
<td><%=licId%></td>
<td><%=ownerId%></td>
<td><%=licNum%></td>
<td><%=licType%></td>
<td><%=issue%></td>
<td><%=expiry%></td>
<td><% if(st.equals("Approved")){ %><span class="badge-approved">Approved</span><% } else if(st.equals("Pending")){ %><span class="badge-pending">Pending</span><% } else { %><span class="badge-rejected"><%=st%></span><% } %></td>
<td>
<a href="editLicense.jsp?id=<%=rs.getInt("id")%>" class="btn btn-action btn-edit"><i class="fas fa-edit"></i></a>
<a href="viewApprovedLicenses.jsp?delete=<%=rs.getInt("id")%>&filter=<%=filter%>" class="btn btn-action btn-delete" onclick="return confirm('Are you sure to delete this license?');"><i class="fas fa-trash"></i></a>
</td>
</tr>
<% } if(!found){ %><tr><td colspan='9' class="text-center">No <%=filter%> licenses found.</td></tr><% } %>
<% }catch(Exception e){ out.println("<tr><td colspan='9'>Error: "+e.getMessage()+"</td></tr>"); } %>
</tbody></table>
</div></div></div></div></div></div>
<script src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
</body></html>