<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduVerify | Academic Document Verification Platform</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <link rel="stylesheet" href="assets/css/style.css">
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

    <!-- Features Section -->
    <section id="features" class="features text-center">
        <div class="container">
            <h2 class="fw-bold mb-5">Powerful Verification Features</h2>
            <div class="row g-4">
                <div class="col-lg-3 col-md-6">
                    <div class="feature-box">
                        <i class="bi bi-file-earmark-arrow-up"></i>
                        <h5>Document Upload</h5>
                        <p>College upload academic certificates which are instantly assigned unique hash & QR codes for identification.</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="feature-box">
                        <i class="bi bi-shield-check"></i>
                        <h5>College Validation</h5>
                        <p>College verify authenticity of uploaded certificates and send the hash both students and companies dash</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="feature-box">
                        <i class="bi bi-building-check"></i>
                        <h5>Company Verification</h5>
                        <p>Companies scan student QR to verify document integrity and authenticity in real time.</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <div class="feature-box">
                        <i class="bi bi-qr-code-scan"></i>
                        <h5>QR + Hash Security</h5>
                        <p>Dual-layer verification ensures zero tampering or forgery through advanced cryptographic hashing.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Workflow Section -->
    <section id="workflow" class="workflow">
        <div class="container text-center">
            <h2 class="fw-bold mb-5">How the Verification Works</h2>
            <div class="row g-4">
                <div class="col-lg-3 col-md-6">
                    <div class="workflow-step">
                        <img src="https://images.unsplash.com/photo-1607746882042-944635dfe10e?auto=format&fit=crop&w=800&q=80" alt="Student Upload">
                        <h6 class="mt-3 fw-bold">1. Student Certificates</h6>
                        <p>Student check their certificates and send the hash and QR to companies.</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
    <div class="workflow-step">
        <!-- College Approves -->
        <img 
            src="https://images.pexels.com/photos/8199568/pexels-photo-8199568.jpeg?auto=compress&cs=tinysrgb&w=800"
            alt="College Approves">
        <h6 class="mt-3 fw-bold">2. College Uploads</h6>
        <p>College upload Student educational certificates and sends a secure QR code with hash ID.</p>
    </div>
</div>

<div class="col-lg-3 col-md-6">
    <div class="workflow-step">
        <!-- Company Scans -->
        <img 
            src="https://images.pexels.com/photos/3184465/pexels-photo-3184465.jpeg?auto=compress&cs=tinysrgb&w=800"
            alt="Company Scans">
        <h6 class="mt-3 fw-bold">3. Company Scans</h6>
        <p>Recruiters scan the QR code to instantly validate authenticity and fetch verified details.</p>
    </div>
</div>

               

                <div class="col-lg-3 col-md-6">
                    <div class="workflow-step">
                        <img src="https://images.unsplash.com/photo-1605810230434-7631ac76ec81?auto=format&fit=crop&w=800&q=80" alt="Verified Trust">
                        <h6 class="mt-3 fw-bold">4. Verified Trust</h6>
                        <p>Hash and QR comparison ensures data integrity, preventing fake</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- About Section -->
    <section id="about" class="about-section">
        <div class="container">
            <div class="row align-items-center g-5">
                <div class="col-lg-6">
                    <img src="https://images.unsplash.com/photo-1605902711622-cfb43c4437b5?auto=format&fit=crop&w=800&q=80" class="img-fluid" alt="About EduVerify">
                </div>
                <div class="col-lg-6">
                    <h2 class="fw-bold mb-3">About EduVerify</h2>
                    <p>EduVerify is a next-generation academic verification platform built to bring transparency and trust to educational credentials. By integrating QR codes, hash encryption, and institutional authentication, it ensures that only genuine certificates reach recruiters.</p>
                    <ul class="list-unstyled mt-3">
                        <li><i class="bi bi-check2-circle text-success"></i> Cloud-Based Secure Storage</li>
                        <li><i class="bi bi-check2-circle text-success"></i> SHA-256 Encrypted Document Hashing</li>
                        <li><i class="bi bi-check2-circle text-success"></i> Instant QR Validation for Employers</li>
                    </ul>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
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
