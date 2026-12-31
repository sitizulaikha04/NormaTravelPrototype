<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<c:if test="${empty sessionScope.currentUser || sessionScope.currentUser.role != 'admin'}">
    <c:redirect url="login.jsp" />
</c:if>
<c:set var="lang" value="${empty sessionScope.lang ? 'EN' : sessionScope.lang}" />
<!DOCTYPE html>
<html>
<head>
    <title>Tour Packages Management - Norma Travel & Tours</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body>
    <jsp:include page="navbar.jsp" />
    <div class="container pb-5">
        <div class="nt-subtitle">${lang == 'BM' ? 'Portal Operasi' : 'Operations Portal'}</div>
        <h2 class="fw-bold mb-1">${lang == 'BM' ? 'Pengurusan Armada & Pakej' : 'Fleet & Tour Management'}</h2>
        <p class="text-muted mb-3">${lang == 'BM' ? 'Urus senarai kenderaan dan pakej pelancongan.' : 'Maintain vehicle and tour listings.'}</p>

        <!-- Tab switcher -->
        <div class="d-inline-flex gap-1 p-1 mb-4 nt-card">
            <a href="list" class="btn btn-light btn-sm">${lang == 'BM' ? 'Kenderaan' : 'Vehicles'}</a>
            <a href="portal?action=adminTours" class="btn nt-btn-navy btn-sm">${lang == 'BM' ? 'Pakej Pelancongan' : 'Tour Packages'}</a>
        </div>

        <!-- Form tambah Tour Package (Admin) -->
        <div class="nt-card p-3 mb-4">
            <form action="portal" method="post" class="row g-2 align-items-end">
                <input type="hidden" name="action" value="addTour">
                <div class="col-md-3"><label class="form-label small fw-semibold">Package Title</label>
                    <input type="text" name="title" class="form-control" placeholder="e.g. Langkawi Getaway" required></div>
                <div class="col-md-3"><label class="form-label small fw-semibold">Destination</label>
                    <input type="text" name="destination" class="form-control" placeholder="Langkawi" required></div>
                <div class="col-md-2"><label class="form-label small fw-semibold">Duration</label>
                    <input type="text" name="duration" class="form-control" placeholder="3D2N" required></div>
                <div class="col-md-2"><label class="form-label small fw-semibold">Price/Pax (MYR)</label>
                    <input type="number" step="0.01" name="pricePerPax" class="form-control" placeholder="450" required></div>
                <div class="col-md-2"><button type="submit" class="btn nt-btn-navy w-100">+ Add New</button></div>
            </form>
        </div>

        <!-- Jadual Tour Packages (ikut UI-17) -->
        <div class="nt-card overflow-hidden">
            <table class="table align-middle mb-0">
                <thead style="background:#f8fafc;">
                    <tr class="text-muted small">
                        <th>Title</th>
                        <th>Destination</th>
                        <th>Duration</th>
                        <th>Price per Pax (MYR)</th>
                        <th>Status</th>
                        <th>Actions</th>
                        <th>Package ID</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="t" items="${listTour}">
                        <tr>
                            <td class="fw-bold">${t.title}</td>
                            <td>${t.destination}</td>
                            <td>${t.duration}</td>
                            <td>MYR ${t.pricePerPax}</td>
                            <td><span class="nt-badge-avail">● ${t.status}</span></td>
                            <td>
                                <a href="portal?action=deleteTour&id=${t.packageID}" class="btn btn-sm btn-outline-danger"
                                   onclick="return confirm('Delete this tour package?');">Delete</a>
                            </td>
                            <td class="text-muted small">PK-00${t.packageID}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>