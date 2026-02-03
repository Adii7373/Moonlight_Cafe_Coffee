<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>
    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>    
    
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Moonlight Cafe - Admin Dashboard</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    :root {
        --primary: #2c3e50;
        --secondary: #34495e;
        --accent: #8e44ad;
        --accent-light: #9b59b6;
        --danger: #e74c3c;
        --danger-dark: #c0392b;
        --success: #2ecc71;
        --success-dark: #27ae60;
        --warning: #f39c12;
        --info: #3498db;
        --light: #ecf0f1;
        --dark: #2c3e50;
        --text-light: #f5f5f5;
        --text-dark: #333;
        --shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        --shadow-lg: 0 10px 15px rgba(0, 0, 0, 0.2);
        --transition: all 0.3s ease;
        --border-radius: 12px;
        --border-radius-sm: 8px;
    }

    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
        background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
        color: var(--text-light);
        min-height: 100vh;
        padding: 20px;
        position: relative;
        overflow-x: hidden;
    }

    body::before {
        content: '';
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: url('data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAlIiBoZWlnaHQ9IjEwMCUiPjxkZWZzPjxwYXR0ZXJuIGlkPSJwYXR0ZXJuIiB3aWR0aD0iNDAiIGhlaWdodD0iNDAiIHBhdHRlcm5Vbml0cz0idXNlclNwYWNlT25Vc2UiIHBhdHRlcm5UcmFuc2Zvcm09InJvdGF0ZSgzMCkiPjxjaXJjbGUgY3g9IjIwIiBjeT0iMjAiIHI9IjAuNSIgZmlsbD0icmdiYSgyNTUsMjU1LDI1NSwwLjA1KSIvPjwvcGF0dGVybj48L2RlZnM+PHJlY3QgZmlsbD0idXJsKCNwYXR0ZXJuKSIgd2lkdGg9IjEwMCUiIGhlaWdodD0iMTAwJSIvPjwvc3ZnPg==');
        z-index: -1;
    }

    .container {
        max-width: 1400px;
        margin: 0 auto;
    }

    .header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 20px 0;
        margin-bottom: 30px;
        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
    }

    .logo {
        display: flex;
        align-items: center;
        gap: 15px;
    }

    .logo-icon {
        font-size: 2.5rem;
        color: var(--accent-light);
        filter: drop-shadow(0 0 10px rgba(142, 68, 173, 0.5));
    }

    .logo-text {
        font-size: 2.2rem;
        font-weight: 700;
        background: linear-gradient(to right, #8e44ad, #3498db);
        -webkit-background-clip: text;
        background-clip: text;
        color: transparent;
        letter-spacing: 1px;
    }

    .admin-info {
        display: flex;
        align-items: center;
        gap: 10px;
        background: rgba(255, 255, 255, 0.1);
        padding: 10px 20px;
        border-radius: var(--border-radius);
        backdrop-filter: blur(10px);
    }

    .admin-avatar {
        width: 40px;
        height: 40px;
        border-radius: 50%;
        background: linear-gradient(135deg, var(--accent), var(--info));
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-weight: bold;
    }

    .stats-container {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 20px;
        margin-bottom: 30px;
    }

    .stat-card {
        background: rgba(255, 255, 255, 0.1);
        border-radius: var(--border-radius);
        padding: 25px;
        display: flex;
        align-items: center;
        gap: 20px;
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 255, 255, 0.1);
        transition: var(--transition);
        box-shadow: var(--shadow);
    }

    .stat-card:hover {
        transform: translateY(-5px);
        box-shadow: var(--shadow-lg);
        background: rgba(255, 255, 255, 0.15);
    }

    .stat-icon {
        width: 70px;
        height: 70px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.8rem;
    }

    .orders-icon {
        background: linear-gradient(135deg, var(--info), #2980b9);
    }

    .users-icon {
        background: linear-gradient(135deg, var(--success), var(--success-dark));
    }

    .coffee-icon {
        background: linear-gradient(135deg, var(--warning), #e67e22);
    }

    .stat-info h3 {
        font-size: 1rem;
        font-weight: 500;
        margin-bottom: 5px;
        opacity: 0.8;
    }

    .stat-value {
        font-size: 2.2rem;
        font-weight: 700;
    }

    .dashboard-content {
        display: grid;
        grid-template-columns: 1fr;
        gap: 30px;
    }

    .section {
        background: rgba(255, 255, 255, 0.05);
        border-radius: var(--border-radius);
        padding: 25px;
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 255, 255, 0.1);
        box-shadow: var(--shadow);
        transition: var(--transition);
    }

    .section:hover {
        background: rgba(255, 255, 255, 0.08);
    }

    .section-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 20px;
        padding-bottom: 15px;
        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
    }

    .section-title {
        font-size: 1.5rem;
        font-weight: 600;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .section-title i {
        color: var(--accent-light);
    }

    .items-container {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
        gap: 20px;
    }

    .item-card {
        background: rgba(255, 255, 255, 0.08);
        border-radius: var(--border-radius-sm);
        padding: 20px;
        transition: var(--transition);
        border: 1px solid rgba(255, 255, 255, 0.05);
        position: relative;
        overflow: hidden;
    }

    .item-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 5px;
        height: 100%;
    }

    .order-item::before {
        background: linear-gradient(to bottom, var(--info), #2980b9);
    }

    .user-item::before {
        background: linear-gradient(to bottom, var(--success), var(--success-dark));
    }

    .coffee-item::before {
        background: linear-gradient(to bottom, var(--warning), #e67e22);
    }

    .item-card:hover {
        transform: translateY(-3px);
        background: rgba(255, 255, 255, 0.12);
        box-shadow: var(--shadow);
    }

    .item-field {
        margin-bottom: 10px;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .field-label {
        font-weight: 600;
        color: rgba(255, 255, 255, 0.7);
        min-width: 120px;
    }

    .field-value {
        color: var(--text-light);
    }

    .delete-btn {
        background: linear-gradient(135deg, var(--danger), var(--danger-dark));
        color: white;
        border: none;
        padding: 8px 16px;
        border-radius: var(--border-radius-sm);
        cursor: pointer;
        font-weight: 500;
        display: flex;
        align-items: center;
        gap: 8px;
        transition: var(--transition);
        margin-top: 15px;
        width: 100%;
        justify-content: center;
    }

    .delete-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(231, 76, 60, 0.3);
    }

    .action-buttons {
        display: flex;
        justify-content: center;
        gap: 15px;
        margin-top: 30px;
    }

    .btn {
        padding: 12px 25px;
        border: none;
        border-radius: var(--border-radius);
        font-weight: 600;
        cursor: pointer;
        transition: var(--transition);
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .refresh-btn {
        background: linear-gradient(135deg, var(--success), var(--success-dark));
        color: white;
    }

    .refresh-btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 6px 12px rgba(46, 204, 113, 0.3);
    }

    .delete-all-btn {
        background: linear-gradient(135deg, var(--danger), var(--danger-dark));
        color: white;
    }

    .delete-all-btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 6px 12px rgba(231, 76, 60, 0.3);
    }

    .empty-state {
        text-align: center;
        padding: 40px 20px;
        color: rgba(255, 255, 255, 0.6);
    }

    .empty-state i {
        font-size: 3rem;
        margin-bottom: 15px;
        opacity: 0.5;
    }

    .confirmation-modal {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0, 0, 0, 0.7);
        display: flex;
        align-items: center;
        justify-content: center;
        z-index: 1000;
        backdrop-filter: blur(5px);
        opacity: 0;
        visibility: hidden;
        transition: var(--transition);
    }

    .confirmation-modal.active {
        opacity: 1;
        visibility: visible;
    }

    .modal-content {
        background: linear-gradient(135deg, #2c3e50, #34495e);
        border-radius: var(--border-radius);
        padding: 30px;
        max-width: 500px;
        width: 90%;
        box-shadow: var(--shadow-lg);
        transform: translateY(20px);
        transition: var(--transition);
    }

    .confirmation-modal.active .modal-content {
        transform: translateY(0);
    }

    .modal-header {
        display: flex;
        align-items: center;
        gap: 15px;
        margin-bottom: 20px;
    }

    .modal-icon {
        width: 50px;
        height: 50px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.5rem;
        background: var(--danger);
    }

    .modal-title {
        font-size: 1.5rem;
        font-weight: 600;
    }

    .modal-body {
        margin-bottom: 25px;
        line-height: 1.6;
    }

    .modal-actions {
        display: flex;
        gap: 15px;
        justify-content: flex-end;
    }

    .modal-btn {
        padding: 10px 20px;
        border: none;
        border-radius: var(--border-radius-sm);
        font-weight: 600;
        cursor: pointer;
        transition: var(--transition);
    }

    .modal-cancel {
        background: rgba(255, 255, 255, 0.1);
        color: var(--text-light);
    }

    .modal-cancel:hover {
        background: rgba(255, 255, 255, 0.2);
    }

    .modal-confirm {
        background: var(--danger);
        color: white;
    }

    .modal-confirm:hover {
        background: var(--danger-dark);
    }

    .notification {
        position: fixed;
        top: 20px;
        right: 20px;
        padding: 15px 25px;
        border-radius: var(--border-radius);
        background: var(--success);
        color: white;
        box-shadow: var(--shadow-lg);
        display: flex;
        align-items: center;
        gap: 10px;
        transform: translateX(150%);
        transition: transform 0.4s ease;
        z-index: 1001;
    }

    .notification.show {
        transform: translateX(0);
    }

    .notification.error {
        background: var(--danger);
    }

    @media (max-width: 768px) {
        .stats-container {
            grid-template-columns: 1fr;
        }
        
        .items-container {
            grid-template-columns: 1fr;
        }
        
        .header {
            flex-direction: column;
            gap: 20px;
            text-align: center;
        }
        
        .action-buttons {
            flex-direction: column;
        }
    }

    .pulse {
        animation: pulse 2s infinite;
    }

    @keyframes pulse {
        0% {
            box-shadow: 0 0 0 0 rgba(142, 68, 173, 0.7);
        }
        70% {
            box-shadow: 0 0 0 10px rgba(142, 68, 173, 0);
        }
        100% {
            box-shadow: 0 0 0 0 rgba(142, 68, 173, 0);
        }
    }

    .floating-elements {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        pointer-events: none;
        z-index: -1;
    }

    .floating-element {
        position: absolute;
        border-radius: 50%;
        background: rgba(255, 255, 255, 0.03);
        animation: float 15s infinite linear;
    }

    @keyframes float {
        0% {
            transform: translateY(0) rotate(0deg);
        }
        100% {
            transform: translateY(-1000px) rotate(720deg);
        }
    }
</style>
</head>
<body>
    <div class="floating-elements">
        <!-- Floating elements will be generated by JavaScript -->
    </div>

    <div class="container">
        <div class="header">
            <div class="logo">
                <div class="logo-icon pulse">
                    <i class="fas fa-moon"></i>
                </div>
                <h1 class="logo-text">Moonlight Cafe Admin</h1>
            </div>
            <div class="admin-info">
                <div class="admin-avatar">
                    <i class="fas fa-user-shield"></i>
                </div>
                <div>
                    <div>Administrator</div>
                    <div style="font-size: 0.8rem; opacity: 0.7;">Last login: Just now</div>
                </div>
            </div>
        </div>

        <div class="stats-container">
            <div class="stat-card">
                <div class="stat-icon orders-icon">
                    <i class="fas fa-shopping-bag"></i>
                </div>
                <div class="stat-info">
                    <h3>Total Orders</h3>
                    <div class="stat-value">${totalOrders}</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon users-icon">
                    <i class="fas fa-users"></i>
                </div>
                <div class="stat-info">
                    <h3>Registered Users</h3>
                    <div class="stat-value">${totalUsers}</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon coffee-icon">
                    <i class="fas fa-coffee"></i>
                </div>
                <div class="stat-info">
                    <h3>Coffee Items</h3>
                    <div class="stat-value">14</div>
                </div>
            </div>
        </div>

        <div class="dashboard-content">
            <!-- Orders Section -->
            <div class="section">
                <div class="section-header">
                    <h2 class="section-title"><i class="fas fa-shopping-bag"></i> Orders Management</h2>
                    <div class="section-count">Total: ${totalOrders}</div>
                </div>
                
                <c:choose>
                    <c:when test="${not empty ordersList}">
                        <div class="items-container">
                            <c:forEach var="order" items="${ordersList}">
                                <div class="item-card order-item">
                                    <div class="item-field">
                                        <span class="field-label">Order ID:</span>
                                        <span class="field-value">${order.id}</span>
                                    </div>
                                    <div class="item-field">
                                        <span class="field-label">Date:</span>
                                        <span class="field-value">${order.date}</span>
                                    </div>
                                    <div class="item-field">
                                        <span class="field-label">Order Name:</span>
                                        <span class="field-value">${order.ordername}</span>
                                    </div>
                                    <div class="item-field">
                                        <span class="field-label">Quantity:</span>
                                        <span class="field-value">${order.quantity}</span>
                                    </div>
                                    <div class="item-field">
                                        <span class="field-label">User:</span>
                                        <span class="field-value">${order.user.fullname}</span>
                                    </div>
                                    
                                    <form id="deleteOrder${order.id}" action="deleteOrder" method="post">
                                        <input type="hidden" name="orderId" value="${order.id}">
                                        <button type="button" class="delete-btn" 
                                                onclick="showConfirmationModal('order', ${order.id}, 'deleteOrder${order.id}')">
                                            <i class="fas fa-trash-alt"></i> Delete Order
                                        </button>
                                    </form>
                                </div>
                            </c:forEach>
                        </div>
                        
                        <!-- Delete All Orders Button -->
                        <div class="action-buttons">
                            <form action="deleteAllOrders" method="post" onsubmit="return confirmAction('all orders')">
                                <button type="submit" class="btn delete-all-btn">
                                    <i class="fas fa-trash"></i> DELETE ALL ORDERS
                                </button>
                            </form>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <i class="fas fa-shopping-bag"></i>
                            <h3>No orders found</h3>
                            <p>There are currently no orders in the system.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Users Section -->
            <div class="section">
                <div class="section-header">
                    <h2 class="section-title"><i class="fas fa-users"></i> Users Management</h2>
                    <div class="section-count">Total: ${totalUsers}</div>
                </div>
                
                <c:choose>
                    <c:when test="${not empty users}">
                        <div class="items-container">
                            <c:forEach var="u" items="${users}">
                                <div class="item-card user-item">
                                    <div class="item-field">
                                        <span class="field-label">User ID:</span>
                                        <span class="field-value">${u.id}</span>
                                    </div>
                                    <div class="item-field">
                                        <span class="field-label">Email:</span>
                                        <span class="field-value">${u.email}</span>
                                    </div>
                                    <div class="item-field">
                                        <span class="field-label">Full Name:</span>
                                        <span class="field-value">${u.fullname}</span>
                                    </div>
                                    <div class="item-field">
                                        <span class="field-label">Phone:</span>
                                        <span class="field-value">${u.phonenumber}</span>
                                    </div>
                                    <div class="item-field">
                                        <span class="field-label">Password:</span>
                                        <span class="field-value">••••••••</span>
                                    </div>
                                    
                                    <form id="deleteUser${u.id}" action="deleteUser" method="post">
                                        <input type="hidden" name="userId" value="${u.id}">
                                        <button type="button" class="delete-btn" 
                                                onclick="showConfirmationModal('user', ${u.id}, 'deleteUser${u.id}')">
                                            <i class="fas fa-trash-alt"></i> Delete User
                                        </button>
                                    </form>
                                </div>
                            </c:forEach>
                        </div>
                        
                        <!-- Delete All Users Button -->
                        <div class="action-buttons">
                            <form action="deleteAllUsers" method="post" onsubmit="return confirmAction('all users')">
                                <button type="submit" class="btn delete-all-btn">
                                    <i class="fas fa-trash"></i> DELETE ALL USERS
                                </button>
                            </form>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <i class="fas fa-users"></i>
                            <h3>No users found</h3>
                            <p>There are currently no users in the system.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Coffee Section -->
            <div class="section">
                <div class="section-header">
                    <h2 class="section-title"><i class="fas fa-coffee"></i> Coffee Menu Management</h2>
                    <div class="section-count">Total: ${totalCoffee}</div>
                </div>
                
                <c:choose>
                    <c:when test="${not empty coffee}">
                        <div class="items-container">
                            <c:forEach var="c" items="${coffee}">
                                <div class="item-card coffee-item">
                                    <div class="item-field">
                                        <span class="field-label">Coffee ID:</span>
                                        <span class="field-value">${c.id}</span>
                                    </div>
                                    <div class="item-field">
                                        <span class="field-label">Coffee Name:</span>
                                        <span class="field-value">${c.name}</span>
                                    </div>
                                    <div class="item-field">
                                        <span class="field-label">Coffee Price:</span>
                                        <span class="field-value">$${c.price}</span>
                                    </div>
                                    
                                    <form id="deleteCoffee${c.id}" action="deleteCoffee" method="post">
                                        <input type="hidden" name="coffeeId" value="${c.id}">
                                        <button type="button" class="delete-btn" 
                                                onclick="showConfirmationModal('coffee', ${c.id}, 'deleteCoffee${c.id}')">
                                            <i class="fas fa-trash-alt"></i> Delete Coffee
                                        </button>
                                    </form>
                                </div>
                            </c:forEach>
                        </div>
                        
                        <!-- Delete All Coffees Button -->
                        <div class="action-buttons">
                            <form action="deleteAllCoffees" method="post" onsubmit="return confirmAction('all coffees')">
                                <button type="submit" class="btn delete-all-btn">
                                    <i class="fas fa-trash"></i> DELETE ALL COFFEES
                                </button>
                            </form>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <i class="fas fa-coffee"></i>
                            <h3>No coffee items found</h3>
                            <p>There are currently no coffee items in the menu.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Action Buttons -->
        <div class="action-buttons">
            <form action="finaladmin" method="post">
                <button type="submit" class="btn refresh-btn">
                    <i class="fas fa-sync-alt"></i> Refresh Data
                </button>
            </form>
        </div>
    </div>

    <!-- Confirmation Modal -->
    <div class="confirmation-modal" id="confirmationModal">
        <div class="modal-content">
            <div class="modal-header">
                <div class="modal-icon">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
                <h3 class="modal-title" id="modalTitle">Confirm Deletion</h3>
            </div>
            <div class="modal-body" id="modalBody">
                Are you sure you want to delete this item?
            </div>
            <div class="modal-actions">
                <button type="button" class="modal-btn modal-cancel" id="modalCancel">Cancel</button>
                <button type="button" class="modal-btn modal-confirm" id="modalConfirm">Delete</button>
            </div>
        </div>
    </div>

    <!-- Notification -->
    <div class="notification" id="notification">
        <i class="fas fa-check-circle"></i>
        <span id="notificationText">Action completed successfully!</span>
    </div>

    <script>
        // Create floating elements
        const floatingContainer = document.querySelector('.floating-elements');
        for (let i = 0; i < 15; i++) {
            const element = document.createElement('div');
            element.classList.add('floating-element');
            const size = Math.random() * 100 + 20;
            element.style.width = `${size}px`;
            element.style.height = `${size}px`;
            element.style.left = `${Math.random() * 100}%`;
            element.style.top = `${Math.random() * 100 + 100}%`;
            element.style.animationDuration = `${Math.random() * 20 + 15}s`;
            element.style.animationDelay = `${Math.random() * 5}s`;
            floatingContainer.appendChild(element);
        }

        // Modal functionality
        const modal = document.getElementById('confirmationModal');
        const modalTitle = document.getElementById('modalTitle');
        const modalBody = document.getElementById('modalBody');
        const modalCancel = document.getElementById('modalCancel');
        const modalConfirm = document.getElementById('modalConfirm');
        const notification = document.getElementById('notification');
        const notificationText = document.getElementById('notificationText');

        let currentFormId = '';

        function showConfirmationModal(type, id, formId) {
            currentFormId = formId;
            
            let itemText = '';
            switch(type) {
                case 'order':
                    itemText = `order #${id}`;
                    break;
                case 'user':
                    itemText = `user #${id}`;
                    break;
                case 'coffee':
                    itemText = `coffee item #${id}`;
                    break;
            }
            
            modalTitle.textContent = `Delete ${itemText}`;
            modalBody.textContent = `Are you sure you want to delete ${itemText}? This action cannot be undone.`;
            modal.classList.add('active');
        }

        function confirmAction(type) {
            return confirm(`⚠️ ARE YOU SURE YOU WANT TO DELETE ALL ${type.toUpperCase()}? This action cannot be undone!`);
        }

        modalCancel.addEventListener('click', () => {
            modal.classList.remove('active');
        });

        modalConfirm.addEventListener('click', () => {
            document.getElementById(currentFormId).submit();
            modal.classList.remove('active');
            showNotification('Item deleted successfully!');
        });

        function showNotification(message, isError = false) {
            notificationText.textContent = message;
            notification.classList.remove('error');
            
            if (isError) {
                notification.classList.add('error');
                notification.querySelector('i').className = 'fas fa-exclamation-circle';
            } else {
                notification.querySelector('i').className = 'fas fa-check-circle';
            }
            
            notification.classList.add('show');
            
            setTimeout(() => {
                notification.classList.remove('show');
            }, 3000);
        }

        // Close modal when clicking outside
        window.addEventListener('click', (event) => {
            if (event.target === modal) {
                modal.classList.remove('active');
            }
        });

        // Add animation to stat cards on page load
        document.addEventListener('DOMContentLoaded', () => {
            const statCards = document.querySelectorAll('.stat-card');
            statCards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.2}s`;
                card.classList.add('animate__animated', 'animate__fadeInUp');
            });
        });
    </script>
</body>
</html>