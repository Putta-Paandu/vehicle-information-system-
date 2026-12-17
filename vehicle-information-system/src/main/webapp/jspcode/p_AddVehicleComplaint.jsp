// OLD - DELETE THIS
String username = session.getAttribute("username").toString();
...
ps=con.prepareStatement(
"INSERT INTO vehicle_complaints(vehicle_number,complaint_type,description,location,officer_name,police_station,complaint_date,status,officer_id) VALUES(?,?,?,?,?,?,CURDATE(),'Open',?)");
ps.setString(1,vehicle_number);
ps.setString(2,complaint_type);
ps.setString(3,description);
ps.setString(4,location);
ps.setString(5,officer_name);
ps.setString(6,police_station);
ps.setString(7,username);
ps.executeUpdate();