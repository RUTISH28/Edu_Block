<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, connection.Dbconnection" %>

<%
    String companyName = (String) session.getAttribute("company_name");
    String companyEmail = (String) session.getAttribute("email");

    if (companyName == null || companyEmail == null) {
        response.sendRedirect("company_login.jsp");
        return;
    }

    String searchEmail = request.getParameter("email");
    ResultSet rs = null;
    boolean studentFound = false;

    if (searchEmail != null && !searchEmail.trim().isEmpty()) {
        try {
            Dbconnection db = new Dbconnection();
            Connection conn = db.getConnection();

            PreparedStatement pst = conn.prepareStatement(
                    "SELECT sd.*, cr.college_name, cr.college_code, cr.email AS college_email "
                    + "FROM student_documents sd "
                    + "JOIN college_register cr ON sd.college_id = cr.id "
                    + "WHERE sd.email = ?"
            );
            pst.setString(1, searchEmail);
            rs = pst.executeQuery();

            if (rs.isBeforeFirst()) {  // checks if resultset has any row before calling next()
                studentFound = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Request College Verification | EduVerify</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
       <style>
/* ======== GLOBAL DESIGN ======== */


.card {
    background: #ffffffcc;
    backdrop-filter: blur(10px);
    border-radius: 16px;
    border: none;
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
}

h4 {
    font-weight: 700;
    color: #333;
}

/* ======== BUTTONS ======== */
.btn-gradient {
    background: linear-gradient(45deg, #007bff, #6610f2);
    border: none;
    color: white;
    font-weight: 600;
    padding: 10px 16px;
    border-radius: 8px;
    transition: 0.3s ease;
}
.btn-gradient:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 10px rgba(0,0,0,0.20);
}

.btn-success, .btn-primary, .btn-info {
    font-weight: 600;
    border-radius: 8px;
}

/* ======== TABLE DESIGN ======== */
table {
    border-radius: 12px;
    overflow: hidden;
}

.table thead {
    background: linear-gradient(45deg, #007bff, #6610f2);
    color: white;
    font-size: 15px;
    text-align: center;
}

.table tbody tr {
    transition: 0.25s;
}
.table tbody tr:hover {
    background: #f7f9fc;
}

/* Column text cleanup */
.table td, .table th {
    padding: 14px;
    vertical-align: middle;
}

/* ===== Input Style ===== */
.form-control {
    border-radius: 10px;
    padding: 12px;
    border: 1px solid #bbb;
}

.form-control:focus {
    border-color: #6610f2;
    box-shadow: 0 0 6px rgba(102,16,242,.3);
}

</style>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
    <style>
.btn-gradient {
    background: linear-gradient(90deg, #0d6efd, #00c6ff);
    color: #fff;
    border: none;
    border-radius: 8px;
    padding: 10px 15px;
    font-weight: 600;
    transition: all 0.3s ease;
}

.btn-gradient:hover {
    background: linear-gradient(90deg, #007bff, #0096c7);
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0, 123, 255, 0.3);
}
</style>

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

        <!-- ✅ Main Content -->
        <div class="container mt-5">
            <div class="card p-4">
                <h4 class="mb-4 text-center">Request College for Student Document Verification</h4>

                <!-- Search Student Form -->
                <form method="get" action="Req_College.jsp" class="row g-3 mb-4">
                    <div class="col-md-10">
                        <input type="email" name="email" class="form-control" placeholder="Enter Student Email ID" value="<%= (searchEmail != null ? searchEmail : "")%>" required>
                    </div>
                    <div class="col-md-2">
    <button type="submit" class="btn btn-gradient w-100">
        <i class="bi bi-search me-1"></i> Search
    </button>
</div>

                </form>

                <% if (studentFound) { %>
                <div class="table-responsive">
                    <table class="table table-bordered align-middle">
                        <thead>
                            <tr>
                                <th>Student Name</th>
                                <th>Email</th>
                                <th>University Roll No</th>
                                <th>Branch</th>
                                <th>Passed Out Year</th>
                                <th>Document Type</th>
                                <th>College Name</th>
                                <th>College Code</th>
                                <th>College Email</th>
                                <th>Request</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                while (rs.next()) {
                            %>
                            <tr>
                                <td><%= rs.getString("student_name")%></td>
                                <td><%= rs.getString("email")%></td>
                                <td><%= rs.getString("uni_roll_no")%></td>
                                <td><%= rs.getString("branch")%></td>
                                <td><%= rs.getString("passedout_yr")%></td>
                                <td><%= rs.getString("doc_type")%></td>
                                <td><%= rs.getString("college_name")%></td>
                                <td><%= rs.getString("college_code")%></td>
                                <td><%= rs.getString("college_email")%></td>
                                <td>
    <%
        String studentEmailDB = rs.getString("email");
        int docIdDB = rs.getInt("id");
        String currentStatus = "pending"; // default

        try {
            Dbconnection dbc2 = new Dbconnection();
            Connection con2 = dbc2.getConnection();

            PreparedStatement psStatus = con2.prepareStatement(
                "SELECT status FROM verification_requests WHERE student_email=? AND doc_id=? and company_email=? ORDER BY id DESC LIMIT 1"
            );
            psStatus.setString(1, studentEmailDB);
            psStatus.setInt(2, docIdDB);
            psStatus.setString(3, companyEmail);

            ResultSet rsStatus = psStatus.executeQuery();
            
            if (rsStatus.next()) {
                currentStatus = rsStatus.getString("status");
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    %>

    <% if (currentStatus.equals("pending")) { %>

        <!-- PENDING → Show Request Button -->
        <form action="Send_Verification_Request" method="post">
            <input type="hidden" name="student_id" value="<%= rs.getInt("student_id") %>">
            <input type="hidden" name="student_name" value="<%= rs.getString("student_name") %>">
            <input type="hidden" name="student_email" value="<%= rs.getString("email") %>">
            <input type="hidden" name="uni_roll_no" value="<%= rs.getString("uni_roll_no") %>">
            <input type="hidden" name="institution" value="<%= rs.getString("institution") %>">
            <input type="hidden" name="branch" value="<%= rs.getString("branch") %>">
            <input type="hidden" name="passedout_yr" value="<%= rs.getString("passedout_yr") %>">
            <input type="hidden" name="doc_type" value="<%= rs.getString("doc_type") %>">
            <input type="hidden" name="doc_id" value="<%= rs.getString("id") %>">

            <input type="hidden" name="college_id" value="<%= rs.getInt("college_id") %>">
            <input type="hidden" name="college_email" value="<%= rs.getString("college_email") %>">

            <input type="hidden" name="company_name" value="<%= companyName %>">
            <input type="hidden" name="company_email" value="<%= companyEmail %>">

            <button type="submit" class="btn btn-success btn-sm">Request Verification</button>
        </form>

    <% } else if (currentStatus.equals("requested")) { %>

        <!-- REQUESTED → Disable Button -->
        <button class="btn btn-primary btn-sm" disabled>
            Requested
        </button>

    <% } else if (currentStatus.equals("Sent to company")) { %>

        <!-- SENT TO COMPANY → Disable Button -->
        <button class="btn btn-info btn-sm" disabled>
            Valid Student
        </button>

    <% } %>
</td>

                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
                        
                       
                <% } else if (searchEmail != null) {%>
                <div class="alert alert-warning text-center">No student record found for email <b><%= searchEmail%></b>.</div>
                <% }%>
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
    