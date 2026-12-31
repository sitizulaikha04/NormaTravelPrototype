<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>FPX Online Payment - Norma Travel & Tours</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    <div class="container pb-5">
        <div class="nt-subtitle">Customer Portal</div>
        <h2 class="fw-bold mb-1">FPX Online Payment</h2>
        <p class="text-muted mb-4">Review your reservation and select your bank.</p>

        <div class="row g-4">
            <div class="col-md-7">
                <div class="nt-card p-4">
                    <h5 class="fw-bold mb-3">Booking summary</h5>
                    <div class="row g-3">
                        <div class="col-6">
                            <small class="text-muted d-block">Item</small>
                            <div class="fw-semibold">${booking.itemName} - ${booking.plateOrDest}</div>
                        </div>
                        <div class="col-6">
                            <small class="text-muted d-block">Customer</small>
                            <div class="fw-semibold">${booking.customerName}</div>
                        </div>
                        <div class="col-6">
                            <small class="text-muted d-block">Pickup Location</small>
                            <div class="fw-semibold">${booking.pickupLocation} · ${booking.pickupDate}</div>
                        </div>
                        <div class="col-6">
                            <small class="text-muted d-block">Return Location</small>
                            <div class="fw-semibold">${booking.returnLocation} · ${booking.returnDate}</div>
                        </div>
                        <div class="col-12 border-top pt-3 mt-3">
                            <small class="text-muted d-block">Total</small>
                            <div class="fw-bold fs-4">MYR ${booking.totalAmount}</div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-5">
                <div class="nt-card p-4">
                    <h5 class="fw-bold mb-3"><span class="badge bg-success-subtle text-success me-2">FPX</span> Online banking</h5>
                    <form action="portal" method="post">
                        <input type="hidden" name="action" value="processPayment">
                        <input type="hidden" name="bookingID" value="${booking.bookingID}">
                        <div class="mb-3">
                            <label class="form-label small fw-semibold">Select your bank</label>
                            <select class="form-select" required>
                                <option value="">Select an option</option>
                                <option>Maybank2u</option>
                                <option>CIMB Clicks</option>
                                <option>Bank Islam</option>
                                <option>RHB Now</option>
                            </select>
                        </div>
                        <div class="mb-4">
                            <label class="form-label small fw-semibold">Preview outcome</label>
                            <select name="outcome" class="form-select">
                                <option value="success">Successful payment</option>
                                <option value="failed">Failed payment</option>
                            </select>
                        </div>
                        <button type="submit" class="btn nt-btn-navy w-100 py-2">Pay Now via FPX →</button>
                        <div class="text-muted small text-center mt-2">Simulation only. No money is transferred.</div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>