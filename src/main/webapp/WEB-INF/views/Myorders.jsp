<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/staticfiles/Css/orderdesign.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
<form action="mineorders" method="post">
    <!-- Remove the form since we're using GET mapping -->
    <div class="dashboard-container">
        <!-- Header Section -->
        <header class="dashboard-header">
            <div class="header-content">
                <div class="user-welcome">
                    <h1 class="welcome-title">
                        <i class="fas fa-shopping-bag"></i>
                        My Orders
                    </h1>
                    <p class="welcome-subtitle">Welcome back, <span class="user-name">${user.fullname}</span></p>
                </div>
                <div class="header-controls">
                    <button class="theme-toggle" id="themeToggle">
                        <i class="fas fa-moon"></i>
                        <span>Dark Mode</span>
                    </button>
                    
                </div>
            </div>
        </header>

        <!-- Stats Overview -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-box-open"></i>
                </div>
                <div class="stat-content">
                    <h3>Total Orders</h3>
                    <p class="stat-value">${ordersList.size()}</p>
                </div>
                <div class="stat-decoration"></div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fas fa-user-circle"></i>
                </div>
                <div class="stat-content">
                    <h3>User ID</h3>
                    <p class="stat-value">#${user.id}</p>
                </div>
                <div class="stat-decoration"></div>
            </div>
        </div>

        <!-- Orders Section -->
        <main class="orders-section">
            <div class="section-header">
                <h2>
                    <i class="fas fa-list"></i>
                    Order History
                </h2>
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" id="searchInput" placeholder="Search orders...">
                </div>
            </div>

            <c:choose>
                <c:when test="${not empty ordersList}">
                    <div class="table-container">
                        <table class="orders-table">
                            <thead>
                                <tr>
                             
                                    <th>Date</th>
                                    <th>Order Name</th>
                                    <th>Quantity</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="order" items="${ordersList}" varStatus="status">
                                    <tr class="order-row" data-order-id="${order.id}">
                                         
                                        <td class="order-date">
                                            <i class="fas fa-calendar"></i>
                                            ${order.date}
                                        </td>
                                        <td class="order-name">
                                            <div class="order-info">
                                                <div class="order-icon">
                                                    <i class="fas fa-coffee"></i>
                                                </div>
                                                <span>${order.ordername}</span>
                                            </div>
                                        </td>
                                        <td class="order-quantity">
                                            <span class="quantity-badge">${order.quantity}</span>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <div class="empty-icon">
                            <i class="fas fa-inbox"></i>
                        </div>
                        <h3>No Orders Found</h3>
                        <p>You haven't placed any orders yet.</p>
                        <a href="${pageContext.request.contextPath}/ordertaken" class="btn-primary">
                            <i class="fas fa-plus"></i>
                            Place Your First Order
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </main>
    </div>
    </form>

    <script type="text/javascript" src="${pageContext.request.contextPath}/staticfiles/Js/orderdesignJs.js"></script>
</body>
</html>