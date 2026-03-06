<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Company Registration | EduVerify</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduVerify | Academic Document Verification Platform</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

   

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .student{
            display:flex;
            justify-content:center;
            
            
        }
       
        .register-card {
            background-color: white;
            padding: 2.5rem;
            border-radius: 20px;
            box-shadow: 0px 5px 25px rgba(0,0,0,0.3);
            width: 100%;
            max-width: 600px;
        }
        .btn-primary {
            background-color: #0072ff;
            border: none;
            border-radius: 10px;
        }
        .btn-primary:hover {
            background-color: #005bb5;
        }
        .form-control {
            border-radius: 10px;
        }
    </style>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>


    <!-- Display messages -->
    <%
            String msg = (String) session.getAttribute("msg");
            if (msg != null) {
        %>
        <script> alert("<%=msg%>");</script>
        <%
            }
            session.removeAttribute("msg");
        %>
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
            <a class="nav-link <%= request.getRequestURI().contains("index") ? "active" : "" %>" href="index.jsp">
                <i class="bi bi-house-door"></i> Home
            </a>
        </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle <%= request.getRequestURI().contains("student_") ? "active" : "" %>"
                            href="#" id="studentDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            Student
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item <%= request.getRequestURI().contains("student_register") ? "active" : "" %>" href="student_register.jsp">
                                <i class="bi bi-person-plus"></i> Register</a></li>
                            <li><a class="dropdown-item <%= request.getRequestURI().contains("student_login") ? "active" : "" %>" href="student_login.jsp">
                                <i class="bi bi-box-arrow-in-right"></i> Login</a></li>
                        </ul>
                    </li>

                    <!-- College Dropdown -->
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle <%= request.getRequestURI().contains("College_") ? "active" : "" %>"
                            href="#" id="collegeDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            College
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item <%= request.getRequestURI().contains("College_register") ? "active" : "" %>" href="College_register.jsp">
                                <i class="bi bi-building-add"></i> Register</a></li>
                            <li><a class="dropdown-item <%= request.getRequestURI().contains("College_login") ? "active" : "" %>" href="College_login.jsp">
                                <i class="bi bi-box-arrow-in-right"></i> Login</a></li>
                        </ul>
                    </li>

                    <!-- Company Dropdown -->
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle <%= request.getRequestURI().contains("Company_") ? "active" : "" %>"
                            href="#" id="companyDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            Company
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item <%= request.getRequestURI().contains("Company_register") ? "active" : "" %>" href="Company_register.jsp">
                                <i class="bi bi-briefcase-fill"></i> Register</a></li>
                            <li><a class="dropdown-item <%= request.getRequestURI().contains("Company_Login") ? "active" : "" %>" href="Company_Login.jsp">
                                <i class="bi bi-box-arrow-in-right"></i> Login</a></li>
                        </ul>
                    </li>

                    <!-- Logout -->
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
    <br>
    <br>
    <div class="student">


<div class="register-card">
    <h3 class="text-center mb-4">🏢 Company Registration</h3>

    <form action="Company_register" method="post">

        <!-- Company Details -->
        <div class="mb-3">
            <label class="form-label">Company Name</label>
            <input type="text" name="company_name" class="form-control" placeholder="Enter your company name" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Company Code</label>
            <input type="text" name="company_code" class="form-control" placeholder="Unique code for company" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Official Email</label>
            <input type="email" name="email" class="form-control" placeholder="E.g., hr@company.com" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Contact Number</label>
            <input type="text" name="contact" class="form-control" placeholder="10-digit contact number" pattern="[0-9]{10}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Address</label>
            <textarea name="address" class="form-control" rows="3" placeholder="Enter full office address" required></textarea>
        </div>

        <div class="mb-3">
            <label class="form-label">Industry / Sector</label>
            <input type="text" name="industry" class="form-control" placeholder="E.g., IT, Finance, Manufacturing" required>
        </div>

        <!-- Login Credentials -->
        <div class="mb-3">
            <label class="form-label">Username</label>
            <input type="text" name="username" class="form-control" placeholder="Create a username" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password" name="password" class="form-control" placeholder="Create a strong password" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Confirm Password</label>
            <input type="password" name="confirm_password" class="form-control" placeholder="Re-enter password" required>
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-primary w-100">Register</button>
        </div>

        <div class="text-center mt-3">
            <p>Already registered? <a href="Company_Login.jsp">Login here</a></p>
        </div>

    </form>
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
