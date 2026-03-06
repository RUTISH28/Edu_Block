<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*, connection.Dbconnection" %>
<%@ page import="com.google.zxing.*, com.google.zxing.qrcode.QRCodeWriter, com.google.zxing.common.BitMatrix" %>
<%@ page import="java.awt.image.BufferedImage, javax.imageio.ImageIO" %>
<%@ page import="java.io.*, javax.servlet.ServletOutputStream" %>

<%
    // --- SESSION CHECK ---HttpSession session = request.getSession(false);
    if (session == null || session.getAttribute("id") == null) {
        response.sendRedirect("student_login.jsp");
        return;
    }

    int student_id = (Integer) session.getAttribute("id");
    String student_name = (String) session.getAttribute("student_name");
    String student_email = (String) session.getAttribute("email");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Uploaded Documents | EduVerify</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
       
        .navbar { background-color: #0d47a1; }
        .navbar-brand, .nav-link { color: #fff !important; }
        .card { border-radius: 12px; box-shadow: 0 3px 10px rgba(0,0,0,0.1); }
        .qr-img { width: 100px; height: 100px; }
    </style>
    <link rel="stylesheet" href="assets/css/style.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body>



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
            <a class="nav-link <%= request.getRequestURI().contains("student_home") ? "active" : "" %>" href="student_home.jsp">
                <i class="bi bi-house-door"></i> Home
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("view_hashQr") ? "active" : "" %>" href="view_hashQr.jsp">
                View Hash
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("company_doc_req") ? "active" : "" %>" href="company_doc_req.jsp">
                View Document Req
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

<div class="container mt-5">
    <h3 class="text-center text-primary mb-4">Uploaded Documents - <%= student_name %></h3>

    <%
        try {
            Dbconnection db = new Dbconnection();
            String sql = "SELECT * FROM student_documents WHERE student_id='" + student_id + "'";
            ResultSet rs = db.Select(sql);

            if (!rs.isBeforeFirst()) {
    %>
            <div class="alert alert-info text-center">No documents uploaded yet.</div>
    <%
            } else {
                while (rs.next()) {
                    String docType = rs.getString("doc_type");
                    String hashValue = rs.getString("hash_value");
                    String filePath = rs.getString("file_path");
                    String uniRoll = rs.getString("uni_roll_no");
                    String institution = rs.getString("institution");
                    String branch = rs.getString("branch");
                    String passedOut = rs.getString("passedout_yr");
                    String uploadedAt = rs.getString("uploaded_at");

                    // === Generate QR code ===
                    String qrData =
                        "University Roll No: " + uniRoll + "\n" +
                        "Student Name: " + student_name + "\n" +
                        "Email: " + student_email + "\n" +
                        "Institution: " + institution + "\n" +
                        "Branch: " + branch + "\n" +
                        "Passed Out: " + passedOut + "\n" +
                        "Document Type: " + docType + "\n" +
                        "Hash: " + hashValue;

                    QRCodeWriter qrWriter = new QRCodeWriter();
                    BitMatrix bitMatrix = qrWriter.encode(qrData, BarcodeFormat.QR_CODE, 150, 150);
                    BufferedImage qrImage = new BufferedImage(150, 150, BufferedImage.TYPE_INT_RGB);

                    for (int x = 0; x < 150; x++) {
                        for (int y = 0; y < 150; y++) {
                            qrImage.setRGB(x, y, bitMatrix.get(x, y) ? 0xFF000000 : 0xFFFFFFFF);
                        }
                    }

                    ByteArrayOutputStream baos = new ByteArrayOutputStream();
                    ImageIO.write(qrImage, "png", baos);
                    String qrBase64 = Base64.getEncoder().encodeToString(baos.toByteArray());
    %>

    <div class="card mb-4 p-4">
        <div class="row align-items-center">
            <div class="col-md-3 text-center">
                <img src="data:image/png;base64,<%= qrBase64 %>" class="qr-img mb-2" alt="QR Code">
                <p><b>Hash:</b> <small><%= hashValue %></small></p>
            </div>

            <div class="col-md-9">
                <table class="table table-bordered">
                    <tr><th>Document Type</th><td><%= docType %></td></tr>
                    <tr><th>University Roll No</th><td><%= uniRoll %></td></tr>
                    <tr><th>Institution</th><td><%= institution %></td></tr>
                    <tr><th>Branch</th><td><%= branch %></td></tr>
                    <tr><th>Passed Out Year</th><td><%= passedOut %></td></tr>
                    <tr><th>Uploaded At</th><td><%= uploadedAt %></td></tr>
                </table>
                <% int docId = rs.getInt("id"); %>
<a href="download_document?id=<%= docId %>" class="btn btn-success">Download Document</a>
<a href="view_document?id=<%= docId %>" target="_blank" class="btn btn-primary me-2">View Document</a>



            </div>
        </div>
    </div>

    <%
                } // end while
            } // end else
        } catch (Exception e) {
            out.println("<div class='alert alert-danger mt-4'>Error: " + e.getMessage() + "</div>");
        }
    %>
</div>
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
