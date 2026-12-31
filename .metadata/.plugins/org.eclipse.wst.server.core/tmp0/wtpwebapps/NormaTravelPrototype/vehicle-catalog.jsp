<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>Vehicle Catalog - Norma Travel & Tours</title>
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
                <li class="nav-item"><a class="nav-link active fw-semibold text-success" href="portal?action=catalog">Vehicle Rental</a></li>
                <li class="nav-item"><a class="nav-link text-muted" href="portal?action=tours">Tour Package</a></li>
            </ul>
            <form class="row g-2 align-items-end">
                <div class="col-md-4"><label class="form-label small fw-semibold">Pickup Location</label>
                    <input type="text" class="form-control" value="Kuala Terengganu Airport"></div>
                <div class="col-md-3"><label class="form-label small fw-semibold">Pickup Date</label>
                    <input type="date" class="form-control" value="2026-12-31"></div>
                <div class="col-md-3"><label class="form-label small fw-semibold">Return Date</label>
                    <input type="date" class="form-control" value="2027-01-02"></div>
                <div class="col-md-2"><button type="button" class="btn nt-btn-navy w-100">Search</button></div>
            </form>
        </div>

        <div class="row g-4">
            <c:forEach var="v" items="${listVehicle}">
                <div class="col-md-4">
                    <div class="nt-card overflow-hidden h-100">
                        <div class="p-4 text-center" style="background:#eef2f6;">
                            <div style="font-size:48px;">🚗</div>
                        </div>
                        <div class="p-3">
                            <div class="d-flex justify-content-between align-items-center mb-1">
                                <small class="text-muted">${v.plateNumber} · ${v.type}</small>
                                <span class="${v.status == 'Available' ? 'nt-badge-avail' : 'nt-badge-pending'}">● ${v.status}</span>
                            </div>
                            <h5 class="fw-bold mb-3">${v.brandModel}</h5>
                            <div class="d-flex justify-content-between align-items-center">
                                <div><span class="fw-bold">MYR ${v.pricePerDay}</span> <small class="text-muted">/ day</small></div>
                                <form action="portal" method="post" class="d-inline">
                                    <input type="hidden" name="action" value="agreement">
                                    <input type="hidden" name="bookingType" value="Vehicle">
                                    <input type="hidden" name="itemID" value="${v.id}">
                                    <input type="hidden" name="itemName" value="${v.brandModel}">
                                    <input type="hidden" name="plateOrDest" value="${v.plateNumber}">
                                    <input type="hidden" name="pickupLocation" value="Kuala Terengganu Airport">
                                    <input type="hidden" name="pickupDate" value="2026-12-31">
                                    <input type="hidden" name="returnLocation" value="KT City Office">
                                    <input type="hidden" name="returnDate" value="2027-01-02">
                                    <input type="hidden" name="pax" value="1">
                                    <input type="hidden" name="price" value="${v.pricePerDay}">
                                    <button type="submit" class="btn btn-outline-dark btn-sm">Book Now</button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>