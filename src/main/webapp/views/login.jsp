<%@ include file="/includes/header.jsp" %>

<style>
    body {
        background: linear-gradient(135deg, #f0f4ff, #d9e4ff);
    }

    .login-container {
        min-height: 80vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .login-box {
        background-color: #ffffff;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 6px 25px rgba(0, 0, 0, 0.1);
        width: 100%;
        max-width: 420px;
    }

    .form-control:focus {
        box-shadow: 0 0 0 0.2rem rgba(13,110,253,0.25);
        border-color: #0d6efd;
    }

    .login-box h4 {
        font-weight: 600;
        color: #0d6efd;
    }

    .btn-primary {
        background-color: #0d6efd;
        border-color: #0d6efd;
    }

    .btn-primary:hover {
        background-color: #084298;
        border-color: #084298;
    }

    .alert {
        padding: 10px;
        margin-bottom: 15px;
    }
</style>

<div class="login-container">
    <div class="login-box">
        <h4 class="text-center mb-4">Welcome Back!</h4>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger text-center">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/LoginServlet" method="post">
            <div class="mb-3">
                <label for="email" class="form-label">Email address</label>
                <input type="email" class="form-control" id="email" name="email" required placeholder="you@example.com">
            </div>

            <div class="mb-4">
                <label for="password" class="form-label">Password</label>
                <input type="password" class="form-control" id="password" name="password" required placeholder="Enter your password">
            </div>

            <button type="submit" class="btn btn-primary w-100">Login</button>

            <div class="text-center mt-3">
                <a href="register.jsp" class="text-decoration-none">New user? Create an account</a>
            </div>
        </form>
    </div>
</div>

<%@ include file="/includes/footer.jsp" %>
