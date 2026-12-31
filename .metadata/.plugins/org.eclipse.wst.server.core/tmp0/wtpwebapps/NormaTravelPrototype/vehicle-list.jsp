<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<c:if test="${empty sessionScope.currentUser || sessionScope.currentUser.role != 'admin'}">
    <c:redirect url="login.jsp" />
</c:if>
<c:set var="lang" value="${empty sessionScope.lang ? 'EN' : sessionScope.lang}" />
<!DOCTYPE html>
<html>
<head>
    <title>Fleet & Tour Management - Norma Travel & Tours</title>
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
            <a href="list" class="btn nt-btn-navy btn-sm">${lang == 'BM' ? 'Kenderaan' : 'Vehicles'}</a>
            <a href="portal?action=adminTours" class="btn btn-light btn-sm">${lang == 'BM' ? 'Pakej Pelancongan' : 'Tour Packages'}</a>
        </div>

        <!-- Search + Add New Bar -->
        <div class="nt-card p-3 mb-4 d-flex flex-wrap justify-content-between align-items-center gap-3">
            <div style="min-width: 280px; flex: 1;">
                <label class="form-label small fw-semibold mb-1">${lang == 'BM' ? 'Cari kenderaan' : 'Search vehicles'}</label>
                <input type="text" id="searchInput" class="form-control"
                       placeholder="${lang == 'BM' ? 'Nombor plat, model, kategori atau ID' : 'Plate number, model, category or vehicle ID'}"
                       onkeyup="filterVehicles()">
            </div>
            <button type="button" class="btn nt-btn-navy mt-md-4" onclick="openAddModal()">
                + ${lang == 'BM' ? 'Tambah Baru' : 'Add New'}
            </button>
        </div>

        <!-- Vehicle Table -->
        <div class="nt-card overflow-hidden">
            <table class="table align-middle mb-0" id="vehicleTable">
                <thead style="background:#f8fafc;">
                    <tr class="text-muted small">
                        <th>${lang == 'BM' ? 'No. Plat' : 'Plate Number'}</th>
                        <th>Model</th>
                        <th>${lang == 'BM' ? 'Kategori' : 'Category'}</th>
                        <th>${lang == 'BM' ? 'Kadar Harian (MYR)' : 'Daily Rate (MYR)'}</th>
                        <th>Status</th>
                        <th>${lang == 'BM' ? 'Tindakan' : 'Actions'}</th>
                        <th>Vehicle ID</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="v" items="${listVehicle}">
                        <tr>
                            <td class="fw-bold">${v.plateNumber}</td>
                            <td>${v.brandModel}</td>
                            <td>${v.type}</td>
                            <td>MYR ${v.pricePerDay}</td>
                            <td>
                                <span class="${v.status == 'Available' ? 'nt-badge-avail' : 'nt-badge-pending'}">
                                    ● ${v.status}
                                </span>
                            </td>
                            <td>
                                <button type="button" class="btn btn-sm btn-outline-success me-1"
                                        onclick="openEditModal('${v.id}', '${v.plateNumber}', '${v.brandModel}', '${v.type}', '${v.capacity}', '${v.pricePerDay}', '${v.status}')">
                                    ${lang == 'BM' ? 'Ubah' : 'Edit'}
                                </button>
                                <a href="delete?id=${v.id}" class="btn btn-sm btn-outline-danger"
                                   onclick="return confirm('${lang == 'BM' ? 'Pasti mahu padam kenderaan ini?' : 'Confirm delete this vehicle?'}');">
                                    ${lang == 'BM' ? 'Padam' : 'Delete'}
                                </a>
                            </td>
                            <td class="text-muted small">VH-00${v.id}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Modal Add / Edit Vehicle (UI-17) -->
    <div class="modal fade" id="vehicleModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow" style="border-radius:12px;">
                <form id="vehicleForm" action="insert" method="post">
                    <div class="modal-header border-0 pb-0">
                        <h5 class="modal-title fw-bold" id="modalTitle">Add / Edit Vehicle</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <input type="hidden" name="id" id="vId">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold">${lang == 'BM' ? 'No. Plat' : 'Plate Number'}</label>
                                <input type="text" class="form-control" name="plateNumber" id="vPlate" placeholder="e.g. VNF 2184" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold">Model</label>
                                <input type="text" class="form-control" name="brandModel" id="vModel" placeholder="e.g. Perodua Myvi" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold">${lang == 'BM' ? 'Kategori' : 'Category'}</label>
                                <select class="form-select" name="type" id="vType">
                                    <option value="Sedan">Sedan</option>
                                    <option value="Hatchback">Hatchback</option>
                                    <option value="MPV">MPV</option>
                                    <option value="Van">Van</option>
                                    <option value="Bus">Bus</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold">${lang == 'BM' ? 'Kadar Harian (MYR)' : 'Daily Rate (MYR)'}</label>
                                <input type="number" step="0.01" class="form-control" name="pricePerDay" id="vPrice" placeholder="120" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold">${lang == 'BM' ? 'Tempat Duduk' : 'Seats'}</label>
                                <input type="number" class="form-control" name="capacity" id="vCap" value="5" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold">Status</label>
                                <select class="form-select" name="status" id="vStatus">
                                    <option value="Available">Available</option>
                                    <option value="Booked">Booked</option>
                                    <option value="Maintenance">Maintenance</option>
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-0 pt-0">
                        <button type="submit" class="btn nt-btn-navy">
                            ${lang == 'BM' ? 'Simpan ke Katalog' : 'Save to Catalog'}
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const vModal = new bootstrap.Modal(document.getElementById('vehicleModal'));

        function openAddModal() {
            document.getElementById('vehicleForm').action = 'insert';
            document.getElementById('modalTitle').innerText = 'Add New Vehicle';
            document.getElementById('vId').value = '';
            document.getElementById('vPlate').value = '';
            document.getElementById('vModel').value = '';
            document.getElementById('vType').value = 'Sedan';
            document.getElementById('vPrice').value = '';
            document.getElementById('vCap').value = '5';
            document.getElementById('vStatus').value = 'Available';
            vModal.show();
        }

        function openEditModal(id, plate, model, type, cap, price, status) {
            document.getElementById('vehicleForm').action = 'update';
            document.getElementById('modalTitle').innerText = 'Edit Vehicle';
            document.getElementById('vId').value = id;
            document.getElementById('vPlate').value = plate;
            document.getElementById('vModel').value = model;
            document.getElementById('vType').value = type;
            document.getElementById('vCap').value = cap;
            document.getElementById('vPrice').value = price;
            document.getElementById('vStatus').value = status;
            vModal.show();
        }

        function filterVehicles() {
            const q = document.getElementById('searchInput').value.toLowerCase();
            const rows = document.querySelectorAll('#vehicleTable tbody tr');
            rows.forEach(row => {
                row.style.display = row.innerText.toLowerCase().includes(q) ? '' : 'none';
            });
        }
    </script>
</body>
</html>