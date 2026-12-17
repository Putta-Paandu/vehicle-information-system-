<html><head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar bg-white shadow">
<span class="navbar-brand fw-bold text-primary ms-3">Pollution Control Board Panel - ONLY Pollution</span>
<a href="pcb_logout.jsp" class="btn btn-danger me-3">Logout</a>
</nav>
<div class="d-flex">
<div class="bg-dark text-white p-3" style="width:220px;min-height:90vh">
<a href="pcbdash.jsp" target="f" class="text-white d-block mb-2"> Dashboard</a>
<a href="viewPCRequests.jsp" target="f" class="text-white d-block mb-2">PC Requests</a>
<a href="approvedPCDetails.jsp" target="f" class="text-white d-block mb-2">PC Details</a>
<a href="viewFeedback.jsp" target="f" class="text-white d-block mb-2">Feedback</a>
</div>
<iframe name="f" src="pcbdash.jsp" style="flex:1;height:90vh;border:none"></iframe>
</div>
</body></html>