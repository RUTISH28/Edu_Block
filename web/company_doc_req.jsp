<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*, connection.Dbconnection" %>
<%@ page import="com.google.zxing.*, com.google.zxing.qrcode.QRCodeWriter, com.google.zxing.common.BitMatrix" %>
<%@ page import="java.awt.image.BufferedImage, javax.imageio.ImageIO" %>
<%@ page import="java.io.*, javax.servlet.ServletOutputStream" %>

<%
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("id") == null) {
        response.sendRedirect("student_login.jsp");
        return;
    }

    int student_id = (Integer) sess.getAttribute("id");
    String student_name = (String) sess.getAttribute("student_name");
    String student_email = (String) sess.getAttribute("email");

    Connection conn = null;
    PreparedStatement pst = null, pst2 = null;
    ResultSet rs = null, rs2 = null;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Company Document Requests | EduVerify</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
    /* Container Card Styling */
    .company-card {
        background: #ffffff;
        border-radius: 15px;
        transition: all 0.3s ease;
    }

    .company-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 6px 20px rgba(0, 0, 0, 0.08);
    }

    /* Company Info Section */
    .company-info h5 {
        color: #0d6efd;
        font-size: 1.2rem;
        display: flex;
        align-items: center;
    }

    .company-info p {
        font-size: 0.95rem;
        color: #333;
    }

    /* Send Button */
    .btn-send {
        background: linear-gradient(90deg, #007bff, #00c6ff);
        color: #fff;
        font-weight: 600;
        border: none;
        border-radius: 50px;
        padding: 10px 20px;
        transition: all 0.3s ease;
        box-shadow: 0 4px 8px rgba(0, 123, 255, 0.2);
    }

    .btn-send:hover {
        background: linear-gradient(90deg, #0056b3, #0099cc);
        transform: scale(1.05);
        box-shadow: 0 6px 12px rgba(0, 123, 255, 0.3);
    }

    /* Mobile Responsiveness */
    @media (max-width: 767px) {
        .company-card {
            text-align: center;
        }
        .company-info h5 {
            justify-content: center;
        }
    }
</style>

   <link rel="stylesheet" href="assets/css/style.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
</head>
</head>
<body>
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

<div class="container mt-4">
    <h3>📦 Company Document Requests for <%= student_name %></h3>

<%
try {
    Dbconnection db = new Dbconnection();
    conn = db.getConnection();

    pst = conn.prepareStatement(
        "SELECT * FROM doc_requesting_mail WHERE student_email = ? ORDER BY requested_at DESC"
    );
    pst.setString(1, student_email);
    rs = pst.executeQuery();

    boolean hasReq = false;

    while (rs.next()) {
        hasReq = true;

        String companyName = rs.getString("company_name");
        String companyEmail = rs.getString("company_email");
        String docType = rs.getString("doc_type");
        String doc_id = rs.getString("doc_id");
        String status = rs.getString("status");   // <-- NEW

        // Get student document
        pst2 = conn.prepareStatement(
            "SELECT * FROM student_documents WHERE student_id = ? AND doc_type = ?"
        );
        pst2.setInt(1, student_id);
        pst2.setString(2, docType);
        rs2 = pst2.executeQuery();

        if (rs2.next()) {
            String uniRoll = rs2.getString("uni_roll_no");
            String institution = rs2.getString("institution");
            String branch = rs2.getString("branch");
            String passedOut = rs2.getString("passedout_yr");
            String hashValue = rs2.getString("hash_value");

            String qrData =
                "University Roll: " + uniRoll + "\n" +
                "Student Name: " + student_name + "\n" +
                "Email: " + student_email + "\n" +
                "Institution: " + institution + "\n" +
                "Branch: " + branch + "\n" +
                "Passed Out: " + passedOut + "\n" +
                "Document: " + docType + "\n" +
                "Hash: " + hashValue;
%>

    <div class="card p-4 mb-3">
        <div class="row align-items-center">
            <div class="col-md-8 company-info">
                <h5><%= companyName %> (<%= companyEmail %>)</h5>
                <p><b>Requested Document:</b> <%= docType %></p>
                <p><b>Institution:</b> <%= institution %> | <b>Branch:</b> <%= branch %></p>
                <p><b>Passed Out Year:</b> <%= passedOut %></p>
            </div>  

            <div class="col-md-4 text-center">

                <% if(status.equals("requested")) { %>

                    <!-- ENABLED SEND BUTTON -->
                    <form action="Send_QR_To_Company" method="post">
                        <input type="hidden" name="student_email" value="<%= student_email %>">
                        <input type="hidden" name="student_name" value="<%= student_name %>">
                        <input type="hidden" name="company_email" value="<%= companyEmail %>">
                        <input type="hidden" name="company_name" value="<%= companyName %>">
                        <input type="hidden" name="doc_type" value="<%= docType %>">
                        <input type="hidden" name="hash_value" value="<%= hashValue %>">
                        <input type="hidden" name="qr_code" value="<%= qrData %>">
                        <input type="hidden" name="student_id" value="<%= student_id %>">
                        <input type="hidden" name="doc_id" value="<%= doc_id %>">

                        <button type="submit" class="btn btn-send">
                            🚀 Send QR to Company
                        </button>
                    </form>

                <% } else if(status.equals("sent_to_company")) { %>

                    <!-- DISABLED BUTTON -->
                    <button class="btn btn-disabled">
                        ✔ QR Already Sent
                    </button>

                <% } else { %>

                    <!-- STATUS = pending, no action -->
                    <button class="btn btn-disabled">
                        ⏳ Waiting for College Approval
                    </button>

                <% } %>

            </div>
        </div>
    </div>

<%
        }
    }

    if (!hasReq) {
%>
        <div class="alert alert-info text-center mt-4">No document requests yet.</div>
<%
    }

} catch(Exception e) {
    out.println("<div class='alert alert-danger mt-3'>Error: "+e.getMessage()+"</div>");
} finally {
    try { if(rs!=null) rs.close(); } catch(Exception ignored){}
    try { if(pst!=null) pst.close(); } catch(Exception ignored){}
    try { if(rs2!=null) rs2.close(); } catch(Exception ignored){}
    try { if(pst2!=null) pst2.close(); } catch(Exception ignored){}
    try { if(conn!=null) conn.close(); } catch(Exception ignored){}
}
%>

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
