<%@ include file="/includes/header.jsp" %>

<style>
    .auth-container {
        min-height: 80vh;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .auth-box {
        background-color: white;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
        width: 100%;
        max-width: 500px;
    }

    .form-control:focus {
        border-color: #2575fc;
        box-shadow: 0 0 0 0.2rem rgba(37,117,252,0.25);
    }

    .btn-primary {
        background-color: #2575fc;
        border-color: #2575fc;
    }

    .btn-primary:hover {
        background-color: #1a5ae0;
        border-color: #1a5ae0;
    }
</style>

<div class="auth-container">
    <div class="auth-box">
        <h4 class="text-center mb-4 text-primary">Create a New Account</h4>
        <form action="register" method="post">
            <div class="mb-3">
                <label>Name</label>
                <input type="text" class="form-control" name="name" required placeholder="Rohit Kokani">
            </div>

            <div class="mb-3">
                <label>Email</label>
                <input type="email" class="form-control" name="email" required placeholder="you@example.com">
            </div>

            <div class="mb-3">
                <label>Password</label>
                <input type="password" class="form-control" name="password" required placeholder="Password">
            </div>

            <div class="mb-4">
                <label>Role</label>
                <select class="form-control" name="role" required>
                    <option value="">-- Select Role --</option>
                    <option value="student">Student</option>
                    <option value="admin">Admin</option>
                    <option value="warden">Warden</option>
                </select>
            </div>

            <button type="submit" class="btn btn-primary w-100">Register</button>
        </form>
    </div>
</div>

<%@ include file="/includes/footer.jsp" %>
