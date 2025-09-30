<%@ include file="/includes/header.jsp" %>

<div class="container mt-5 mb-5" style="max-width: 700px;">
    <div class="card shadow-lg">
        <div class="card-body bg-white rounded p-4">
            <h2 class="text-center mb-4" style="color: #007BFF;">Contact Us</h2>
            <form action="contactServlet" method="post">
                <div class="mb-3">
                    <label for="name" class="form-label">Your Name</label>
                    <input type="text" name="name" class="form-control" placeholder="Enter your name" required>
                </div>
                <div class="mb-3">
                    <label for="email" class="form-label">Your Email</label>
                    <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
                </div>
                <div class="mb-3">
                    <label for="subject" class="form-label">Subject</label>
                    <input type="text" name="subject" class="form-control" placeholder="Enter subject" required>
                </div>
                <div class="mb-3">
                    <label for="message" class="form-label">Message</label>
                    <textarea name="message" class="form-control" rows="5" placeholder="Type your message" required></textarea>
                </div>
                <button type="submit" class="btn btn-primary w-100">Send Message</button>
            </form>
        </div>
    </div>
</div>

<%@ include file="/includes/footer.jsp" %>
