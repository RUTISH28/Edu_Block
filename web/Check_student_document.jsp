<%@page import="java.io.File"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*,connection.Dbconnection" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%
   
    if (session == null || session.getAttribute("id") == null) {
        response.sendRedirect("college_login.jsp");
        return;
    }

    Integer collegeId = (Integer) session.getAttribute("id");
    String collegeName = (String) session.getAttribute("college_name");

    String docIdParam = request.getParameter("doc_id");
    String requestIdParam = request.getParameter("request_id");

    if (docIdParam == null || docIdParam.trim().isEmpty()) {
        response.sendRedirect("View_company_req.jsp");
        return;
    }

    int docId = Integer.parseInt(docIdParam);
    int requestId = (requestIdParam != null) ? Integer.parseInt(requestIdParam) : 0;

    Connection conn = null;
    PreparedStatement pst = null;
    ResultSet rs = null;
    String studentName="", studentEmail="", uniRollNo="", institution="", branch="", passedOut="", docType="", filePath="", hashValue="", collegeEmail="";
    Timestamp uploadedAt = null;
    int studentId = 0;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Check Student Document | EduVerify</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        
        .card { margin-top: 30px; border-radius: 12px; }
        .btn-primary { background: #0d47a1; border: none; }
        .btn-success { background: #2e7d32; border: none; }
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
        <h3>Student Document Details</h3>
        <p>Logged in as: <b><%= collegeName %></b></p>
        <hr>

<%
    try {
        Dbconnection db = new Dbconnection();
        conn = db.getConnection();
        pst = conn.prepareStatement("SELECT * FROM student_documents WHERE id = ? AND college_id = ?");
        pst.setInt(1, docId);
        pst.setInt(2, collegeId);
        rs = pst.executeQuery();

        if (!rs.next()) {
%>
            <div class="alert alert-warning">No student document found.</div>
<%
        } else {
            studentName = rs.getString("student_name");
            studentEmail = rs.getString("email");
            uniRollNo = rs.getString("uni_roll_no");
            institution = rs.getString("institution");
            branch = rs.getString("branch");
            passedOut = rs.getString("passedout_yr");
            docType = rs.getString("doc_type");
            filePath = rs.getString("file_path");
            hashValue = rs.getString("hash_value");
            uploadedAt = rs.getTimestamp("uploaded_at");
            studentId = rs.getInt("student_id");
            collegeEmail = rs.getString("college_email");

%>

            <table class="table table-bordered">
                <tr><th>Student Name</th><td><%= studentName %></td></tr>
                <tr><th>Email</th><td><%= studentEmail %></td></tr>
                <tr><th>University Roll No</th><td><%= uniRollNo %></td></tr>
                <tr><th>Institution</th><td><%= institution %></td></tr>
                <tr><th>Branch</th><td><%= branch %></td></tr>
                <tr><th>Passed Out</th><td><%= passedOut %></td></tr>
                <tr><th>Document Type</th><td><%= docType %></td></tr>
                <tr><th>Uploaded At</th><td><%= uploadedAt %></td></tr>
               
                <tr><th>Download Document</th>
                    <td>
                        
<a href="download_document?id=<%= docId %>" class="btn btn-success">Download Document</a>
<a href="view_document?id=<%= docId %>" target="_blank" class="btn btn-primary me-2">View Document</a>
                    </td>
                </tr>
            </table>

            <form action="Send_to_company" method="post">
                <input type="hidden" name="request_id" value="<%= requestId %>">
                <input type="hidden" name="student_name" value="<%= studentName %>">
                <input type="hidden" name="student_email" value="<%= studentEmail %>">
                <input type="hidden" name="uni_roll_no" value="<%= uniRollNo %>">
                <input type="hidden" name="institution" value="<%= institution %>">
                <input type="hidden" name="branch" value="<%= branch %>">
                <input type="hidden" name="passedout_yr" value="<%= passedOut %>">
                <input type="hidden" name="doc_type" value="<%= docType %>">
                <input type="hidden" name="hash_value" value="<%= hashValue %>">
                <input type="hidden" name="file_path" value="<%= filePath %>">
                <input type="hidden" name="student_id" value="<%= studentId %>">
                <input type="hidden" name="college_id" value="<%= collegeId %>">
                <input type="hidden" name="college_email" value="<%= collegeEmail %>">
                 <input type="hidden" name="docIdParam" value="<%= docIdParam %>">
                
                <button type="submit" class="btn btn-success">Send to Company</button>
            </form>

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
