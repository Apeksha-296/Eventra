<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Confirmed | Eventra</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/eventra.css">
</head>
<body class="success-page">
    <main class="success-shell">
        <section class="success-card reveal visible">
            <span class="success-icon">OK</span>
            <p class="eyebrow">Registration received</p>
            <h1>You're in, <%= request.getAttribute("name") %>!</h1>
            <p>
                Your registration for <strong><%= request.getAttribute("eventName") %></strong>
                has been saved for the demo flow.
            </p>
            <div class="success-details">
                <span>Email: <%= request.getAttribute("email") %></span>
                <span>Phone: <%= request.getAttribute("phone") %></span>
                <span>Payment: <%= request.getAttribute("paymentOption") %></span>
            </div>
            <a class="btn primary" href="${pageContext.request.contextPath}/index.jsp">Back to Eventra</a>
        </section>
    </main>
</body>
</html>
