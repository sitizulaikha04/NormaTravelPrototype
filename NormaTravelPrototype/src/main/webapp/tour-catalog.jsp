<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>Tour Packages - Norma Travel & Tours</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    <div class="container pb-5">
        <div class="nt-subtitle">Customer Portal</div>
        <h2 class="fw-bold mb-1">Vehicle &amp; Tour Catalog</h2>
        <p class="text-muted mb-4">Find the right vehicle or tour for your trip.</p>

        <div class="nt-card p-3 mb-4">
            <ul class="nav nav-tabs mb-3">
                <li class="nav-item"><a class="nav-link text-muted" href="portal?action=catalog">Vehicle Rental</a></li>
                <li class="nav-item"><a class="nav-link active fw-semibold text-success" href="portal?action=tours">Tour Package</a></li>
            </ul>
            <!-- Form cepat tambah Tour Package (Admin CRUD) -->
            <form action="portal" method="post" class="row g-2 align-items-end">
                <input type="hidden" name="action" value="addTour">
                <div class="col-md-3"><label class="form-label small fw-semibold">Package Title</label>
                    <input type="text" name="title" class="form-control" placeholder="e.g. Langkawi Getaway" required></div>
                <div class="col-md-3"><label class="form-label small fw-semibold">Destination</label>
                    <input type="text" name="destination" class="form-control" placeholder="Langkawi" required></div>
                <div class="col-md-2"><label class="form-label small fw-semibold">Duration</label>
                    <input type="text" name="duration" class="form-control" placeholder="3D2N" required></div>
                <div class="col-md-2"><label class="form-label small fw-semibold">Price/Pax</label>
                    <input type="number" step="0.01" name="pricePerPax" class="form-control" placeholder="450" required></div>
                <div class="col-md-2"><button type="submit" class="btn nt-btn-navy w-100">+ Add Tour</button></div>
            </form>
        </div>

        <div class="row g-4">
            <c:forEach var="t" items="${listTour}">
                <div class="col-md-4">
                    <div class="nt-card overflow-hidden h-100">
                        <div class="p-4 text-center position-relative" style="background:#e6f4f1;">
                            <span class="badge bg-white text-dark position-absolute top-0 end-0 m-2">${t.duration}</span>
                            <div style="font-size:48px;">🏝️</div>
                        </div>
                        <div class="p-3">
                            <div class="d-flex justify-content-between align-items-center mb-1">
                                <small class="text-muted">📍 ${t.destination}</small>
                                <span class="nt-badge-avail">${t.status}</span>
                            </div>
                            <h5 class="fw-bold mb-3">${t.title}</h5>
                            <div class="d-flex justify-content-between align-items-center">
                                <div><small class="text-muted d-block">Price per Pax (MYR)</small><span class="fw-bold">MYR ${t.pricePerPax}</span></div>
                                <div class="d-flex gap-1">
                                    <form action="portal" method="post" class="d-inline">
                                        <input type="hidden" name="action" value="agreement">
                                        <input type="hidden" name="bookingType" value="Tour">
                                        <input type="hidden" name="itemID" value="${t.packageID}">
                                        <input type="hidden" name="itemName" value="${t.title}">
                                        <input type="hidden" name="plateOrDest" value="${t.destination}">
                                        <input type="hidden" name="pickupLocation" value="Merang Jetty">
                                        <input type="hidden" name="pickupDate" value="2027-01-07">
                                        <input type="hidden" name="returnLocation" value="${t.destination} (${t.duration})">
                                        <input type="hidden" name="returnDate" value="2027-01-09">
                                        <input type="hidden" name="pax" value="2">
                                        <input type="hidden" name="price" value="${t.pricePerPax}">
                                        <button type="submit" class="btn btn-outline-dark btn-sm">Book</button>
                                    </form>
                                    <a href="portal?action=deleteTour&id=${t.packageID}" class="btn btn-outline-danger btn-sm"
                                       onclick="return confirm('Delete tour package?');">×</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>