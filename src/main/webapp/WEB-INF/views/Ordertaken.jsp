<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ page import="java.time.LocalDate" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order Here</title>

    <link rel="stylesheet" href="staticfiles/Css/ordertakendesign.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600&family=Inter:wght@300;400;500&display=swap" rel="stylesheet">
</head>

<body>

<div class="container">
    <div class="coffee-background">
        <div class="coffee-bean"></div>
        <div class="coffee-bean"></div>
        <div class="coffee-bean"></div>
    </div>

    <div class="order-card">

        <div class="card-header">
            <div class="icon-container">
                <i class="fas fa-mug-hot"></i>
            </div>
            <h1 class="title">Order Here!</h1>
            <p class="subtitle" id="orderSubtitle">Place your coffee order</p>
        </div>

        <form action="${pageContext.request.contextPath}/ordertaken" method="post" class="order-form">

            <!-- DATE -->
            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-calendar-alt"></i>
                    Ordering Date
                </label>

                <!-- REAL DATE INPUT: ALWAYS DISPLAYS -->
                <input
                    type="date"
                    id="dateDisplay"
                    name="date"
                    class="form-input"
                    value="<%= LocalDate.now() %>"
                    readonly
                >
            </div>

            <!-- COFFEE -->
            <div class="form-group">
                <label for="ordername" class="form-label">
                    <i class="fas fa-coffee"></i>
                    Coffee Name
                </label>
                <input type="text" id="ordername" name="ordername"
                       required class="form-input">
            </div>

            <!-- QUANTITY -->
            <div class="form-group">
                <label for="quantity" class="form-label">
                    <i class="fas fa-sort-amount-up"></i>
                    Quantity
                </label>
                <input type="number" id="quantity" name="quantity"
                       required class="form-input" min="1" max="10" value="1">
            </div>

            <button type="submit" class="submit-btn">
                <span class="btn-text">Place Order</span>
                <i class="fas fa-arrow-right btn-icon"></i>
            </button>
        </form>

        <div class="card-footer">
            <p><i class="fas fa-shield-alt"></i> Secure ordering • Freshly brewed</p>
        </div>
    </div>
</div>

<script src="staticfiles/js/ordertake.js"></script>

<script>
document.addEventListener('DOMContentLoaded', function () {

    // Autofill coffee name from URL
    const params = new URLSearchParams(window.location.search);
    const coffee = params.get('coffee');
    if (coffee) {
        const decoded = decodeURIComponent(coffee);
        document.getElementById('ordername').value = decoded;
        document.getElementById('orderSubtitle').innerHTML =
            'Ordering: <strong>' + decoded + '</strong>';
    }

    // Ensure today's date stays locked
    const dateInput = document.getElementById('dateDisplay');
    const today = new Date().toISOString().split('T')[0];
    dateInput.value = today;
});
</script>

</body>
</html>
