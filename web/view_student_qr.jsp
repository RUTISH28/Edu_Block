<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, connection.Dbconnection" %>

<%
    HttpSession session1 = request.getSession(false);
    if (session1 == null || session1.getAttribute("email") == null) {
        response.sendRedirect("company_login.jsp");
        return;
    }

    String companyEmail = (String) session1.getAttribute("email");
    String companyName = (String) session1.getAttribute("company_name");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Verification Results | Company Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <style>
       
        .navbar{
            background-color: #004aad;
        }
        .navbar-brand, .nav-link {
            color: white !important;
        }
        .card {
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            transition: transform 0.2s;
        }
        .card:hover {
            transform: translateY(-5px);
        }
        .verified {
            color: #0d930d;
            font-weight: bold;
        }
        .not-verified {
            color: #b00020;
            font-weight: bold;
        }
        .qr-img {
            width: 140px;
            height: 140px;
            border-radius: 8px;
            border: 1px solid #ccc;
        }
        .student-img {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            border: 2px solid #004aad;
            object-fit: cover;
        }
        .table th {
            width: 180px;
            background-color: #f9f9f9;
        }
        .image-group {
            display: flex;
            gap: 20px;
            justify-content: center;
            margin-top: 15px;
        }
        .btn-view, .btn-download {
            border-radius: 8px;
            transition: transform 0.2s;
        }
        .btn-view:hover, .btn-download:hover {
            transform: scale(1.05);
        }
        .status-badge {
            font-size: 0.95rem;
            padding: 5px 10px;
            border-radius: 10px;
            font-weight: bold;
            display: inline-block;
            margin-top: 10px;
            margin-left: -64px;
        }
        .verified-badge {
            background-color: #d4f5d4;
            color: #0d930d;
        }
        .not-verified-badge {
            background-color: #f8d7da;
            color: #b00020;
        }
        
        td{
            max-width: 600px;
        }
    </style>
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
            <a class="nav-link <%= request.getRequestURI().contains("Company_Home") ? "active" : "" %>" href="Company_Home.jsp">
                <i class="bi bi-house-door"></i> Home
            </a>
        </li>
          <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("Req_College") ? "active" : "" %>" href="Req_College.jsp">
                Initial Verification
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("company_verification_results") ? "active" : "" %>" href="company_verification_results.jsp">
                 View & Req Document
            </a>
        </li>
        
      
        <li class="nav-item">
            <a class="nav-link <%= request.getRequestURI().contains("view_student_qr") ? "active" : "" %>" href="view_student_qr.jsp">
                View Final Verification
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
    <h3 class="text-center text-primary mb-4">Final Verification Results (Student → Company)</h3>
    <div class="card p-3 mb-4 shadow-sm">
    <label class="fw-bold">Search by Student Email:</label>
    <input type="text" id="emailFilter" class="form-control" placeholder="Enter student email...">
</div>


<%
Connection conn = null;
PreparedStatement pst = null, pst2 = null;
ResultSet rs = null, rs2 = null;

try {
    Dbconnection db = new Dbconnection();
    conn = db.getConnection();

    // ✔ FINAL RESULTS ONLY
    pst = conn.prepareStatement(
        "SELECT * FROM student_qr_responses WHERE company_email=? ORDER BY sent_at DESC"
    );
    pst.setString(1, companyEmail);
    rs = pst.executeQuery();

    if (!rs.isBeforeFirst()) {
%>
        <div class="alert alert-info text-center">No final verification received yet.</div>
<%
    } else {
        while (rs.next()) {

            int studentId = rs.getInt("student_id");
            int docId = rs.getInt("doc_id");
            String studentName = rs.getString("student_name");
            String studentMail = rs.getString("student_email");
            String docType = rs.getString("doc_type");
            String finalStudentHash = rs.getString("hash_value");   // ✔ Student Final Hash

            // GET ORIGINAL COLLEGE HASH
            String collegeHash = null;
            pst2 = conn.prepareStatement("SELECT hash_value, institution, branch FROM student_documents WHERE id=?");
            pst2.setInt(1, docId);
            rs2 = pst2.executeQuery();

            String institution="", branch="";
            if (rs2.next()) {
                collegeHash = rs2.getString("hash_value");
                institution = rs2.getString("institution");
                branch = rs2.getString("branch");
            }

            boolean verified = (collegeHash != null && collegeHash.equals(finalStudentHash));
%>

    <!-- CARD -->
    <div class="card p-4 shadow-sm student-card" data-email="<%= rs.getString("student_email") %>">
        <div class="row">
            <div class="col-md-3 text-center">
                <img src="student_image.jsp?name=<%= studentId %>" class="student-img mb-3">
                <img src="qr_image.jsp?name=<%= docId %>" class="qr-img">

                <div class="<%= verified ? "verified-badge" : "not-verified-badge" %> mt-3">
                    <%= verified ? "✔ VERIFIED DOCUMENT" : "✘ HASH MISMATCH (NOT VERIFIED)" %>
                </div>
            </div>

            <div class="col-md-9">
                <table class="table table-bordered">
                    <tr><th>Student Name</th><td><%= studentName %></td></tr>
                    <tr><th>Email</th><td><%= studentMail %></td></tr>
                    <tr><th>Institution</th><td><%= institution %></td></tr>
                    <tr><th>Branch</th><td><%= branch %></td></tr>
                    <tr><th>Document Type</th><td><%= docType %></td></tr>

                    <tr><th>Student Final Hash</th><td><%= finalStudentHash %></td></tr>
                    <tr><th>College Original Hash</th><td><%= collegeHash %></td></tr>

                    <tr>
                        <th>Verification Status</th>
                        <td><%= verified ? "✔ Genuine Document" : "✘ Possibly Tampered" %></td>
                    </tr>
                </table>

                <a class="btn btn-primary" href="view_document?id=<%= docId %>">View Document</a>
                <a class="btn btn-success" href="download_document?id=<%= docId %>">Download</a>
            </div>
        </div>
    </div>

<%
        }
    }

} catch (Exception e) {
    out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
} finally {
    try { if (rs2 != null) rs2.close(); } catch (Exception ignored) {}
    try { if (pst2 != null) pst2.close(); } catch (Exception ignored) {}
    try { if (rs != null) rs.close(); } catch (Exception ignored) {}
    try { if (pst != null) pst.close(); } catch (Exception ignored) {}
    try { if (conn != null) conn.close(); } catch (Exception ignored) {}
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
<script>
document.getElementById("emailFilter").addEventListener("keyup", function () {
    let value = this.value.toLowerCase().trim();
    let cards = document.querySelectorAll(".student-card");
    let found = false;

    cards.forEach(card => {
        let email = card.getAttribute("data-email").toLowerCase();

        if (email.includes(value)) {
            card.style.display = "block";
            found = true;
        } else {
            card.style.display = "none";
        }
    });

    // Show "No results" message
    let msgBox = document.getElementById("noEmailResults");

    if (!found && value !== "") {
        if (!msgBox) {
            let msg = document.createElement("h4");
            msg.id = "noEmailResults";
            msg.className = "text-center text-danger mt-4";
            msg.innerText = "No matching student emails found!";
            document.querySelector(".container").appendChild(msg);
        }
    } else {
        if (msgBox) msgBox.remove();
    }
});
</script>

    <!-- JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
    