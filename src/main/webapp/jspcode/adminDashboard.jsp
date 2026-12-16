<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@include file="dbconnection.jsp" %>
<%
if(session.getAttribute("admin")==null){
    response.sendRedirect("adminLogin.jsp");
}
%>
<%
int totalUsers = 0;
int totalVehicles = 0;
int totalLicenses = 0;
int totalComplaints = 0;
int totalChallans = 0;
int totalFeedback = 0;
try{
    PreparedStatement ps1 = con.prepareStatement("SELECT COUNT(*) FROM users");
    ResultSet rs1 = ps1.executeQuery();
    if(rs1.next()) totalUsers = rs1.getInt(1);
    PreparedStatement ps2 = con.prepareStatement("SELECT COUNT(*) FROM vehicles");
    ResultSet rs2 = ps2.executeQuery();
    if(rs2.next()) totalVehicles = rs2.getInt(1);
    PreparedStatement ps3 = con.prepareStatement("SELECT COUNT(*) FROM licenses");
    ResultSet rs3 = ps3.executeQuery();
    if(rs3.next()) totalLicenses = rs3.getInt(1);
    PreparedStatement ps4 = con.prepareStatement("SELECT COUNT(*) FROM vehicle_complaints");
    ResultSet rs4 = ps4.executeQuery();
    if(rs4.next()) totalComplaints = rs4.getInt(1);
    try{ ResultSet r5 = con.createStatement().executeQuery("SELECT COUNT(*) FROM traffic_challans"); if(r5.next()) totalChallans = r5.getInt(1); }catch(Exception e){}
    try{ ResultSet r6 = con.createStatement().executeQuery("SELECT COUNT(*) FROM feedback"); if(r6.next()) totalFeedback = r6.getInt(1); }catch(Exception e){}
}catch(Exception e){
    out.println("Error: "+e.getMessage());
}
%>
<!DOCTYPE html>
<html>
<head>
<title>Glass Admin Dashboard</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
<style>
body{ margin:0; font-family: 'Poppins', sans-serif; background: linear-gradient(-45deg,#6a11cb,#2575fc,#ff512f,#dd2476); background-size:400% 400%; animation: gradientBG 12s ease infinite; overflow-x:hidden; }
@keyframes gradientBG{ 0%{background-position:0% 50%;} 50%{background-position:100% 50%;} 100%{background-position:0% 50%;} }
.glass{ background: rgba(255,255,255,0.15); backdrop-filter: blur(15px); -webkit-backdrop-filter: blur(15px); border-radius:20px; border:1px solid rgba(255,255,255,0.3); box-shadow:0 8px 32px rgba(0,0,0,0.2); }
.sidebar{ position:fixed; height:100vh; width:260px; padding:20px; color:#fff; overflow-y:auto; }
.sidebar h4{ text-align:center; margin-bottom:30px; font-weight:600; }
.sidebar a{ display:block; padding:12px 15px; margin:8px 0; color:#fff; text-decoration:none; border-radius:12px; transition:0.3s; cursor:pointer; }
.sidebar a:hover{ background:rgba(255,255,255,0.2); transform:translateX(5px); }
.submenu{ display:none; padding-left:15px; }
.submenu a{ font-size:14px; }
.content{ margin-left:280px; padding:25px; }
.topbar{ padding:15px 20px; display:flex; justify-content:space-between; align-items:center; color:#fff; }
.stat-card{ padding:25px; color:#fff; text-align:center; transition:0.3s; cursor:pointer; }
.stat-card:hover{ transform:translateY(-8px); }
iframe{ width:100%; height:600px; border:none; border-radius:20px; margin-top:20px; background:white; }
@media(max-width:768px){ .sidebar{ left:-260px; transition:0.3s; } .sidebar.active{ left:0; } .content{ margin-left:0; } }
</style>
</head>
<body>
<div class="sidebar glass" id="sidebar">
    <h4>🚗 DVIS Admin</h4>
    <a href="javascript:void(0)" onclick="showDashboard()"><i class="fa fa-home"></i> Dashboard</a>
    <a href="javascript:void(0)" onclick="toggleUserMenu()"><i class="fa fa-users"></i> Users <i class="fa fa-chevron-down float-end"></i></a>
    <div class="submenu" id="userMenu">
        <a href="addUser.jsp" target="contentFrame" class="menu-link"><i class="fa fa-user-plus"></i> Add User</a>
        <a href="manageUsers.jsp" target="contentFrame" class="menu-link"><i class="fa fa-user-gear"></i> Manage Users</a>
    </div>
    <a href="javascript:void(0)" onclick="toggleInsuranceMenu()"><i class="fa fa-building"></i> Insurance Co.s <i class="fa fa-chevron-down float-end"></i></a>
    <div class="submenu" id="insuranceMenu">
        <a href="manageInsuranceCompanies.jsp" target="contentFrame" class="menu-link"><i class="fa fa-briefcase"></i> Manage Companies</a>
    </div>
    <a href="javascript:void(0)" onclick="toggleMenu('vehicleMenu')"><i class="fa fa-car"></i> Vehicle Info <i class="fa fa-chevron-down float-end"></i></a>
    <div class="submenu" id="vehicleMenu">
        <a href="viewVehicles.jsp" target="contentFrame" class="menu-link"><i class="fa fa-list"></i> Vehicle Info</a>
    </div>
    <a href="javascript:void(0)" onclick="toggleMenu('licenseMenu')"><i class="fa fa-id-card"></i> License Info <i class="fa fa-chevron-down float-end"></i></a>
    <div class="submenu" id="licenseMenu">
        <a href="viewApprovedLicenses.jsp" target="contentFrame" class="menu-link"><i class="fa fa-list"></i> License Info</a>
    </div>
    <a href="javascript:void(0)" onclick="toggleMenu('challanMenu')"><i class="fa fa-receipt"></i> Challan Info <i class="fa fa-chevron-down float-end"></i></a>
    <div class="submenu" id="challanMenu">
        <a href="ViewChallanDetails.jsp" target="contentFrame" class="menu-link"><i class="fa fa-list"></i> Challan Info</a>
    </div>
    <a href="viewFeedback.jsp" target="contentFrame" class="menu-link"><i class="fa fa-comments"></i> Feedback</a>
    <a href="pcb_pollution.jsp" target="contentFrame" class="menu-link"><i class="fa fa-leaf"></i> Pollution - PCB</a>
    <a href="javascript:void(0)" onclick="toggleMenu('renewalMenu')"><i class="fa fa-refresh"></i> Renewal License <i class="fa fa-chevron-down float-end"></i></a>
    <div class="submenu" id="renewalMenu">
        <a href="addRenewal.jsp" target="contentFrame" class="menu-link"><i class="fa fa-plus"></i> Apply Renewal</a>
        <a href="viewApprovedRenewalLicenses.jsp" target="contentFrame" class="menu-link"><i class="fa fa-check"></i> Approved</a>
        <a href="pendingRenewalRequest.jsp" target="contentFrame" class="menu-link"><i class="fa fa-clock"></i> Pending</a>
    </div>
    <a href="adminLogout.jsp"><i class="fa fa-sign-out-alt"></i> Logout</a>
</div>
<div class="content">
    <div class="topbar glass">
        <button class="btn btn-light d-md-none" onclick="toggleSidebar()"><i class="fa fa-bars"></i></button>
        <h5>Welcome, <%=session.getAttribute("admin")%></h5>
        <a href="adminLogout.jsp" class="btn btn-danger btn-sm">Logout</a>
    </div>
    <div class="row mt-4" id="dashboardSection">
        <div class="col-md-3 col-sm-6 mb-4"><div class="glass stat-card" onclick="openPage('manageUsers.jsp')"><h6>Total Users</h6><h2><%=totalUsers%></h2><i class="fa fa-users fa-2x"></i></div></div>
        <div class="col-md-3 col-sm-6 mb-4"><div class="glass stat-card" onclick="openPage('viewVehicles.jsp')"><h6>Total Vehicles</h6><h2><%=totalVehicles%></h2><i class="fa fa-car fa-2x"></i></div></div>
        <div class="col-md-3 col-sm-6 mb-4"><div class="glass stat-card" onclick="openPage('viewApprovedLicenses.jsp')"><h6>Total Licenses</h6><h2><%=totalLicenses%></h2><i class="fa fa-id-card fa-2x"></i></div></div>
        <div class="col-md-3 col-sm-6 mb-4"><div class="glass stat-card" onclick="openPage('ViewChallanDetails.jsp')"><h6>Total Challans</h6><h2><%=totalChallans%></h2><i class="fa fa-receipt fa-2x"></i></div></div>
        <div class="col-md-3 col-sm-6 mb-4"><div class="glass stat-card" onclick="openPage('viewFeedback.jsp')"><h6>Total Feedback</h6><h2><%=totalFeedback%></h2><i class="fa fa-comments fa-2x"></i></div></div>
        <div class="col-md-3 col-sm-6 mb-4"><div class="glass stat-card" onclick="openPage('pcb_pollution.jsp')"><h6>Pollution - PCB</h6><h2>View</h2><i class="fa fa-leaf fa-2x"></i></div></div>
        <div class="col-md-3 col-sm-6 mb-4"><div class="glass stat-card" onclick="openPage('pendingRenewalRequest.jsp')"><h6>Renewal License</h6><h2>View</h2><i class="fa fa-refresh fa-2x"></i></div></div>
        <div class="col-md-3 col-sm-6 mb-4"><div class="glass stat-card"><h6>Total Complaints</h6><h2><%=totalComplaints%></h2><i class="fa fa-exclamation-triangle fa-2x"></i></div></div>
    </div>
    <iframe name="contentFrame" id="iframeBox" style="display:none;"></iframe>
</div>
<script>
function toggleUserMenu(){ let m=document.getElementById("userMenu"); m.style.display=(m.style.display==="block")?"none":"block"; }
function toggleInsuranceMenu(){ let m=document.getElementById("insuranceMenu"); m.style.display=(m.style.display==="block")?"none":"block"; }
function toggleMenu(id){ let m=document.getElementById(id); m.style.display=(m.style.display==="block")?"none":"block"; }
function toggleSidebar(){ document.getElementById("sidebar").classList.toggle("active"); }
function openPage(url){ document.getElementById("dashboardSection").style.display="none"; let f=document.getElementById("iframeBox"); f.style.display="block"; f.src=url; }
document.querySelectorAll('.menu-link').forEach(link=>{ link.addEventListener('click',function(){ document.getElementById("dashboardSection").style.display="none"; document.getElementById("iframeBox").style.display="block"; }); });
function showDashboard(){ document.getElementById("dashboardSection").style.display="flex"; document.getElementById("iframeBox").style.display="none"; }
</script>
</body>
</html>