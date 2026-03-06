<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*,connection.Dbconnection" %>
<%
    if (session == null || session.getAttribute("id") == null) {
        response.sendRedirect("college_login.jsp");
        return;
    }

    Integer collegeId = (Integer) session.getAttribute("id");
    String collegeName = (String) session.getAttribute("college_name");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Company Requests | EduVerify</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        
        .card { margin-top: 30px; border-radius: 12px; }
        .btn-primary { background: #0d47a1; border: none; }
        .table thead { background: #0d47a1; color: #fff; }
    </style>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
   
     <%
            String msg = (String) session.getAttribute("msg");
            if (msg != null) {
        %>
        <script> alert("<%=msg%>");</script>
        <%
            }
            session.removeAttribute("msg");
        %>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg fixed-top">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                <i class="bi bi-shield-lock-fill"></i> EduBlock
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="bi bi-list"></span>
            </button>
            
    
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto fw-semibold">
                    <!-- Student Dropdown -->
                     <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("College_home") ? "active" : "" %>" href="College_home.jsp">
                <i class="bi bi-house-door"></i> Home
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("Upload_student_details") ? "active" : "" %>" href="Upload_student_details.jsp">
                Upload Student Documents    
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("View_company_req") ? "active" : "" %>" href="View_company_req.jsp">
               View Company Req
            </a>
        </li>
          <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("View_Students") ? "active" : "" %>" href="View_Students.jsp">
               View Students
            </a>
        </li>
         <li class="nav-item">
                        <a class="nav-link <%= request.getRequestURI().contains("logout") ? "active" : "" %>" href="index.jsp">
                            <i class="bi bi-box-arrow-right"></i> Logout
                        </a>
                    </li>
        
                  
                    
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="hero-content">
            <h1>Verify Academic Documents Instantly</h1>
            <p>EduVerify connects Students, Colleges, and Companies to securely verify academic documents using QR codes and hash values — ensuring authenticity and trust in real-time.</p>
            <a href="student_register.jsp">Get Started</a>
        </div>
    </section>
<div class="container2">
    <div class="card p-4 shadow">
        <h3>Company Verification Requests</h3>
        <p>Logged in as: <b><%= collegeName %></b></p>
        <hr>

        <%
            Dbconnection db = new Dbconnection();
            Connection conn = null;
            PreparedStatement pst = null;
            ResultSet rs = null;

            try {
                conn = db.getConnection();
                pst = conn.prepareStatement("SELECT * FROM verification_requests WHERE college_id = ? ORDER BY requested_at DESC");
                pst.setInt(1, collegeId);
                rs = pst.executeQuery();

                if (!rs.isBeforeFirst()) {
        %>
                    <div class="alert alert-info">No company verification requests found.</div>
        <%
                } else {
        %>
                    <table class="table table-bordered table-striped mt-3">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Student Name</th>
                                <th>Student Email</th>
                                <th>University Roll No</th>
                                <th>Company Name</th>
                                <th>Company Email</th>
                                <th>Requested At</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
<%
    int count = 1;
    while (rs.next()) {

        String status = rs.getString("status");   // 👈 IMPORTANT
%>
    <tr>
        <td><%= count++ %></td>
        <td><%= rs.getString("student_name") %></td>
        <td><%= rs.getString("student_email") %></td>
        <td><%= rs.getString("uni_roll_no") %></td>
        <td><%= rs.getString("company_name") %></td>
        <td><%= rs.getString("company_email") %></td>
        <td><%= rs.getTimestamp("requested_at") %></td>

        <td>
            <% if ("requested".equals(status)) { %>

                
                <form action="Check_student_document.jsp" method="get">
                    <input type="hidden" name="doc_id" value="<%= rs.getInt("doc_id") %>">
                    <input type="hidden" name="request_id" value="<%= rs.getInt("id") %>">
                    <button type="submit" class="btn btn-primary btn-sm">Check</button>
                </form>

            <% } else if ("Sent to company".equals(status)) { %>

            
                <button class="btn btn-success btn-sm" disabled>Checking Completed</button>

            <% } else if ("pending".equals(status)) { %>
            
             
                <button class="btn btn-warning btn-sm" disabled>Waiting for College Response</button>

            <% } else { %>

                <!-- Any Other Undefined Status -->
                <button class="btn btn-secondary btn-sm" disabled>No Action</button>

            <% } %>
        </td>
    </tr>
<%
    } // end while
%>
</tbody>
                    </table>
        <%
                }
            } catch(Exception e) {
                out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
            } finally {
                try { if(rs!=null) rs.close(); } catch(Exception ignore) {}
                try { if(pst!=null) pst.close(); } catch(Exception ignore) {}
                try { if(conn!=null) conn.close(); } catch(Exception ignore) {}
            }
        %>
    </div>
</div>
    <br>
<br>
     <footer class="footer text-light pt-5">
    <div class="container">
        <div class="row gy-4">
            <!-- About Section -->
            <div class="col-lg-4 col-md-6">
                <h5 class="fw-bold mb-3">EduVerify</h5>
                <p>
                    EduVerify is a secure academic certificate verification platform connecting 
                    <strong>Students, Colleges,</strong> and <strong>Companies</strong> to ensure authenticity and transparency. 
                    We aim to eliminate fake credentials and build trust in education verification.
                </p>
            </div>

            <!-- Quick Links -->
            <div class="col-lg-2 col-md-6">
                <h6 class="fw-bold mb-3">Quick Links</h6>
                <ul class="list-unstyled">
                    <li><a href="#" class="footer-link">Home</a></li>
                    <li><a href="#" class="footer-link">About</a></li>
                    <li><a href="#" class="footer-link">How It Works</a></li>
                    <li><a href="#" class="footer-link">Contact</a></li>
                </ul>
            </div>

            <!-- Contact Info -->
            <div class="col-lg-3 col-md-6">
                <h6 class="fw-bold mb-3">Contact Us</h6>
                
                <p><i class="bi bi-envelope-fill me-2"></i>support@eduverify.com</p>
                <p><i class="bi bi-telephone-fill me-2"></i>+91 98765 43210</p>
            </div>

            <!-- Social Links -->
            <div class="col-lg-3 col-md-6">
                <h6 class="fw-bold mb-3">Follow Us</h6>
                <div class="social-links">
                    <a href="#"><i class="bi bi-facebook fs-4 me-3"></i></a>
                    <a href="#"><i class="bi bi-twitter fs-4 me-3"></i></a>
                    <a href="#"><i class="bi bi-linkedin fs-4 me-3"></i></a>
                    <a href="#"><i class="bi bi-instagram fs-4"></i></a>
                </div>
            </div>
        </div>

        

        <!-- Bottom Bar -->
        <div class="text-center pb-3">
            
        </div>
    </div>
</footer>


    <!-- JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
