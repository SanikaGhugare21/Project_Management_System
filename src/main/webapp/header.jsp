<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm">
    <div class="container">
        <!-- Brand -->
        <a class="navbar-brand fw-bold" href="index.jsp">
            <i class="fas fa-tasks"></i> Project Management System
        </a>

        <!-- Toggler for mobile -->
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav"
            aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Menu Items -->
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">

                <!-- User Login -->
                <li class="nav-item">
                    <a class="nav-link" href="login.jsp">
                        <i class="fas fa-user"></i> User
                    </a>
                </li>

                <!-- Admin Login -->
                <li class="nav-item">
                    <a class="nav-link" href="adminLogin.jsp">
                        <i class="fas fa-user-shield"></i> Admin
                    </a>
                </li>

                <!-- Logout -->
                <li class="nav-item">
                    <a class="nav-link text-danger fw-bold" href="LogoutServlet">
                        <i class="fas fa-sign-out-alt"></i> Logout
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>
