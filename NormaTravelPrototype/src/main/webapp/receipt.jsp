<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>Payment Receipt - Norma Travel & Tours</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        @media print { .no-print { display: none !important; } }
    </style>
</head>
<body>
    <div class="no-print"><jsp:include page="navbar.jsp" /></div>
    <div class="container pb-5" style="max-width: 720px;">
        <div class="no-print">
            <div class="nt-subtitle">Customer Portal</div>
            <h2 class="fw-bold mb-1">Payment Result &amp; Receipt</h2>
            <p class="text-muted mb-4">Check your transaction and download a digital receipt.</p>
        </div>

        <c:choose>
            <c:when test="${outcome == 'failed'}">
                <div class="nt-card p-5 text-center mb-3">
                    <div class="fs-1 text-danger mb-2">✖</div>
                    <span class="badge bg-danger-subtle text-danger mb-2">● Failed</span>
                    <h3 class="fw-bold">Payment failed</h3>
                    <p class="text-muted">Ref: ${booking.fpxRefID} · MYR ${booking.totalAmount}</p>
                    <a href="portal?action=payment&id=${booking.bookingID}" class="btn nt-btn-navy">Retry Payment →</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="nt-card p-5 text-center">
                    <div class="rounded-circle bg-success-subtle text-success d-inline-flex align-items-center justify-content-center mb-3" style="width:64px;height:64px;font-size:28px;">✓</div>
                    <div><span class="nt-badge-avail">● Paid</span></div>
                    <h3 class="fw-bold mt-2">Payment successful</h3>
                    <p class="text-muted mb-4">FPX Ref ID: <strong>${booking.fpxRefID}</strong> · <strong>MYR ${booking.totalAmount}</strong></p>

                    <div class="text-start bg-light p-3 rounded small mb-4">
                        <div class="d-flex justify-content-between"><span>Booking Ref:</span><strong>${booking.bookingRef}</strong></div>
                        <div class="d-flex justify-content-between"><span>Customer:</span><strong>${booking.customerName}</strong></div>
                        <div class="d-flex justify-content-between"><span>Item:</span><strong>${booking.itemName} (${booking.plateOrDest})</strong></div>
                        <div class="d-flex justify-content-between"><span>Pickup:</span><strong>${booking.pickupLocation} (${booking.pickupDate})</strong></div>
                        <div class="d-flex justify-content-between"><span>Return:</span><strong>${booking.returnLocation} (${booking.returnDate})</strong></div>
                        <div class="d-flex justify-content-between"><span>E-Signature:</span><em class="fw-semibold">${booking.signatureName}</em></div>
                    </div>

                    <div class="d-flex justify-content-center gap-2 no-print">
                        <button onclick="window.print()" class="btn nt-btn-navy">Download Receipt (PDF)</button>
                        <a href="portal?action=bookings" class="btn btn-outline-secondary">My Bookings →</a>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>