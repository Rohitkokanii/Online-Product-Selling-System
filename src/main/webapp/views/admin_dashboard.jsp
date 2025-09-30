<%@ include file="/includes/header_admin.jsp" %>

<div class="container mt-4">
    <h3 class="mb-4">Admin Dashboard</h3>

    <div class="row">
        <div class="col-md-4">
            <div class="card text-white bg-primary mb-3">
                <div class="card-body">
                    <h5 class="card-title"><i class="bi bi-box-seam"></i> Manage Products</h5>
                    <p class="card-text">Add, edit, or remove products from inventory.</p>
                    <a href="view_products.jsp" class="btn btn-light btn-sm">Go</a>
                </div>
            </div>
        </div>
        
        <div class="col-md-4">
            <div class="card text-white bg-success mb-3">
                <div class="card-body">
                    <h5 class="card-title"><i class="bi bi-card-checklist"></i> View Orders</h5>
                    <p class="card-text">Track and manage customer orders.</p>
                    <a href="view_orders.jsp" class="btn btn-light btn-sm">Go</a>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card text-white bg-dark mb-3">
                <div class="card-body">
                    <h5 class="card-title"><i class="bi bi-people"></i> Manage Users</h5>
                    <p class="card-text">View and manage registered users.</p>
                    <a href="manage_users.jsp" class="btn btn-light btn-sm">Go</a>
                </div>
            </div>
        </div>
    </div>
</div>
