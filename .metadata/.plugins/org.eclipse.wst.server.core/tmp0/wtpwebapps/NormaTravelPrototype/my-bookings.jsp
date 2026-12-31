<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>My Bookings - Norma Travel & Tours</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    <div class="container pb-5">
        <div class="nt-subtitle">Customer Portal</div>
        <h2 class="fw-bold mb-1">My Bookings &amp; History</h2>
        <p class="text-muted mb-4">Track current reservations and past trips.</p>

        <div class="nt-card overflow-hidden">
            <table class="table align-middle mb-0">
                <thead style="background:#f8fafc;">
                    <tr class="text-muted small">
                        <th>Reservation</th>
                        <th>Pickup</th>
                        <th>Return / Tour Details</th>
                        <th>Total</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="b" items="${listBooking}">
                        <tr>
                            <td>
                                <div class="fw-bold">${b.bookingRef}</div>
                                <small class="${b.bookingType == 'Tour' ? 'text-success fw-semibold' : 'text-muted'}">${b.itemName} (${b.plateOrDest})</small>
                            </td>
                            <td>
                                <div>${b.pickupLocation}</div>
                                <small class="text-muted">${b.pickupDate}</small>
                            </td>
                            <td>
                                <div>${b.returnLocation}</div>
                                <small class="text-muted">${b.returnDate} · ${b.pax} pax</small>
                            </td>
                            <td class="fw-semibold">MYR ${b.totalAmount}</td>
                            <td>
                                <span class="${b.status == 'Confirmed' ? 'nt-badge-avail' : 'nt-badge-pending'}">● ${b.status}</span>
                            </td>
                            <td>
                                <a href="portal?action=cancelBooking&id=${b.bookingID}" class="btn btn-sm btn-outline-warning">Cancel</a>
                                <a href="portal?action=deleteBooking&id=${b.bookingID}" class="btn btn-sm btn-outline-danger"
                                   onclick="return confirm('Delete booking record?');">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>