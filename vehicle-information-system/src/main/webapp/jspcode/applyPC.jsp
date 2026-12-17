<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="dbconnection.jsp" %>
<%
    String message = "";
    String username = (String) session.getAttribute("username");
    if(username == null){ response.sendRedirect("v_login.jsp"); return; }
    if(request.getMethod().equalsIgnoreCase("POST")){
        String vehicleId = request.getParameter("vehicle_id");
        String vType = request.getParameter("vehicle_type");
        try {
            String sql = "INSERT INTO pollution_requests(vehicle_number, owner_name, vehicle_type, fuel_type, status) VALUES(?,?,?, 'Petrol', 'Pending')";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, vehicleId); ps.setString(2, username); ps.setString(3, vType);
            int i = ps.executeUpdate();
            if(i > 0){ message = "Pollution Certificate Applied Successfully!"; } else { message = "Application Failed!"; }
        } catch(Exception e){ message = "Error: " + e.getMessage(); }
    }
%>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>Apply Pollution Certificate</title><meta name="viewport" content="width=device-width, initial-scale=1"><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"><style>body{background-color:#f1f4f8;font-family:'Segoe UI',sans-serif;}.pc-card{border-radius:15px;box-shadow:0 10px 25px rgba(0,0,0,0.15);}.submit-btn{background-color:#0d6efd;border:none;}</style></head><body>
<div class="container d-flex justify-content-center align-items-center" style="min-height:100vh;"><div class="col-md-7"><div class="card pc-card p-4">
<h4 class="text-center mb-3">Apply Pollution Certificate</h4>
<% if(!message.equals("")) { %><div class="alert alert-info text-center"><%= message %></div><% } %>
<form method="post">
<div class="mb-3"><label class="form-label">Select Vehicle</label><select name="vehicle_id" class="form-select" required><option value="">Select Vehicle</option>
<% try { PreparedStatement ps2 = con.prepareStatement("SELECT vehicle_number, vehicle_type FROM vehicles WHERE owner_id=? AND vehicle_number IS NOT NULL"); ps2.setString(1, username); ResultSet rs2 = ps2.executeQuery(); while(rs2.next()){ %>
<option value="<%= rs2.getString("vehicle_number") %>"><%= rs2.getString("vehicle_number") %> - <%= rs2.getString("vehicle_type") %></option>
<% } } catch(Exception e){} %>
</select></div>
<div class="mb-3"><label class="form-label">Vehicle Type</label><select name="vehicle_type" class="form-select" required><option value="">Select Vehicle Type</option><option>Bike</option><option>Car</option><option>Auto</option><option>Truck</option><option>Bus</option><option>Others</option></select></div>
<div class="d-grid"><button type="submit" class="btn submit-btn text-white">Apply Certificate</button></div>
</form></div></div></div></body></html>