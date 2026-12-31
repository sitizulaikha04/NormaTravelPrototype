<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>Booking & Agreement - Norma Travel & Tours</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    <div class="container pb-5">
        <div class="nt-subtitle">Customer Portal</div>
        <h2 class="fw-bold mb-1">Booking &amp; Agreement</h2>
        <p class="text-muted mb-4">Set your trip details, review the agreement, and sign.</p>

        <form action="portal" method="post" class="row g-4">
            <input type="hidden" name="action" value="createBooking">
            <input type="hidden" name="bookingType" value="${bookingType}">
            <input type="hidden" name="itemID" value="${itemID}">
            <input type="hidden" name="itemName" value="${itemName}">
            <input type="hidden" name="plateOrDest" value="${plateOrDest}">
            <input type="hidden" name="price" value="${price}">

            <div class="col-md-8">
                <div class="nt-card p-4 mb-3">
                    <h5 class="fw-bold mb-3">Trip details</h5>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Pickup Location</label>
                            <input type="text" name="pickupLocation" class="form-control" value="Kuala Terengganu Airport" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Return / Drop-off Location</label>
                            <input type="text" name="returnLocation" class="form-control" value="KT City Office" required>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label small fw-semibold">Pickup Date</label>
                            <input type="date" name="pickupDate" class="form-control" value="2026-12-31" required>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label small fw-semibold">Return Date</label>
                            <input type="date" name="returnDate" class="form-control" value="2027-01-02" required>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label small fw-semibold">Days / Pax</label>
                            <input type="number" name="pax" id="paxInput" class="form-control" value="1" min="1" onchange="calcTotal()" required>
                        </div>
                    </div>
                </div>

                <div class="nt-card p-4 mb-3">
                    <h5 class="fw-bold mb-3">MyKad / Driving Licence</h5>
                    <label class="form-label small fw-semibold">Driving Licence No - Manual entry</label>
                    <input type="text" name="drivingLicence" class="form-control" placeholder="e.g. D-102938" required>
                </div>

                <div class="nt-card p-4">
                    <h5 class="fw-bold mb-3">Terms &amp; Conditions / Rental Agreement Rules</h5>
                    <div class="p-3 bg-light rounded small text-muted mb-3" style="max-height:110px; overflow-y:auto;">
                        Fuel policy: Return the vehicle with the same fuel level.<br>
                        Speed limit: Observe all posted speed limits and Malaysian road laws.<br>
                        Late fee: Additional rental charges may apply to late returns.<br>
                        Liability: Renters are responsible for traffic fines during the rental period.
                    </div>
                    <div class="form-check mb-3">
                        <input class="form-check-input" type="checkbox" id="agreeCheck" required>
                        <label class="form-check-label small fw-semibold" for="agreeCheck">I agree to the Terms &amp; Conditions</label>
                    </div>
                    <label class="form-label small fw-semibold">E-signature (type your full name)</label>
                    <input type="text" name="signatureName" class="form-control fst-italic" placeholder="e.g. Alya Rahman" required>
                </div>
            </div>

            <div class="col-md-4">
                <div class="nt-card p-4 sticky-top" style="top:20px;">
                    <h5 class="fw-bold mb-3">Price breakdown</h5>
                    <div class="fw-semibold mb-1">${itemName} - ${plateOrDest}</div>
                    <div class="d-flex justify-content-between text-muted small mb-2">
                        <span>Rate</span><span>MYR ${price}</span>
                    </div>
                    <hr>
                    <div class="d-flex justify-content-between fw-bold fs-5 mb-4">
                        <span>Total</span>
                        <span id="totalDisplay">MYR ${price}</span>
                    </div>
                    <button type="submit" class="btn nt-btn-navy w-100 py-2">Proceed to Payment →</button>
                </div>
            </div>
        </form>
    </div>
    <script>
        function calcTotal() {
            const p = parseFloat('${price}') || 0;
            const n = parseInt(document.getElementById('paxInput').value) || 1;
            document.getElementById('totalDisplay').innerText = 'MYR ' + (p * n).toFixed(2);
        }
    </script>
</body>
</html>