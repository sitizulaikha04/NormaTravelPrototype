<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<c:set var="lang" value="${empty sessionScope.lang ? 'EN' : sessionScope.lang}" />
<c:set var="uri" value="${pageContext.request.requestURI}" />
<c:set var="act" value="${param.action}" />
<c:set var="role" value="${sessionScope.currentUser.role}" />

<style>
    body { background-color: #f8fafc; font-family: 'Segoe UI', sans-serif; color: #132b4f; }
    .nt-navbar { background: #fff; border-bottom: 1px solid #e2e8f0; padding: 12px 0; }
    .nt-logo-box { width: 34px; height: 34px; background: #132b4f; color: #fff; font-weight: 800;
        border-radius: 8px; display: inline-flex; align-items: center; justify-content: center; margin-right: 10px; }
    .nt-nav-link { color: #334155; font-weight: 500; padding: 6px 14px; border-radius: 8px; text-decoration: none; font-size: 14px; }
    .nt-nav-link.active, .nt-nav-link:hover { background: #e6f4f1; color: #0f766e; font-weight: 600; }
    .nt-btn-navy { background: #132b4f; color: #fff; border: none; border-radius: 8px; padding: 8px 16px; font-weight: 600; font-size: 14px; }
    .nt-btn-navy:hover { background: #0f2342; color: #fff; }
    .nt-badge-avail { background: #dcfce7; color: #166534; padding: 4px 10px; border-radius: 999px; font-size: 12px; font-weight: 600; }
    .nt-badge-pending { background: #fef3c7; color: #b45309; padding: 4px 10px; border-radius: 999px; font-size: 12px; font-weight: 600; }
    .nt-card { background: #fff; border: 1px solid #e2e8f0; border-radius: 12px; }
    .nt-subtitle { color: #0d9488; font-size: 12px; font-weight: 700; letter-spacing: 0.08em; text-transform: uppercase; }
</style>

<nav class="nt-navbar mb-4">
    <div class="container d-flex justify-content-between align-items-center">
        <a href="${role == 'admin' ? 'list' : 'portal?action=catalog'}" class="d-flex align-items-center text-decoration-none text-dark fw-bold fs-5">
            <span class="nt-logo-box">N</span> Norma Travel &amp; Tours
        </a>

        <div class="d-flex gap-2">
            <c:choose>
                <%-- MENU KHAS UNTUK ADMIN (OPERATIONS PORTAL) --%>
                <c:when test="${role == 'admin'}">
                    <a href="portal?action=adminOverview" class="nt-nav-link ${act == 'adminOverview' ? 'active' : ''}">
                        ${lang == 'BM' ? 'Ringkasan' : 'Overview'}
                    </a>
                    <a href="list" class="nt-nav-link ${uri.contains('vehicle-list') || act == 'adminTours' ? 'active' : ''}">
                        ${lang == 'BM' ? 'Armada & Pakej' : 'Fleet & Tours'}
                    </a>
                    <a href="portal?action=adminGps" class="nt-nav-link ${act == 'adminGps' ? 'active' : ''}">
                        ${lang == 'BM' ? 'Penjejakan GPS' : 'GPS Tracking'}
                    </a>
                    <a href="portal?action=adminReports" class="nt-nav-link ${act == 'adminReports' ? 'active' : ''}">
                        ${lang == 'BM' ? 'Laporan' : 'Reports'}
                    </a>
                </c:when>

                <%-- MENU KHAS UNTUK CUSTOMER (CUSTOMER PORTAL) --%>
                <c:otherwise>
                    <a href="portal?action=catalog" class="nt-nav-link ${act == 'catalog' || uri.contains('vehicle-catalog') ? 'active' : ''}">
                        ${lang == 'BM' ? 'Katalog Kenderaan' : 'Browse Fleet'}
                    </a>
                    <a href="portal?action=tours" class="nt-nav-link ${act == 'tours' || uri.contains('tour-catalog') ? 'active' : ''}">
                        ${lang == 'BM' ? 'Pakej Pelancongan' : 'Tour Packages'}
                    </a>
                    <a href="portal?action=bookings" class="nt-nav-link ${act == 'bookings' || uri.contains('my-bookings') ? 'active' : ''}">
                        ${lang == 'BM' ? 'Tempahan Saya' : 'My Bookings'}
                    </a>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="d-flex align-items-center gap-3">
            <div class="btn-group btn-group-sm">
                <a href="auth?action=lang&set=BM" class="btn ${lang == 'BM' ? 'nt-btn-navy' : 'btn-outline-secondary'}">BM</a>
                <a href="auth?action=lang&set=EN" class="btn ${lang == 'EN' ? 'nt-btn-navy' : 'btn-outline-secondary'}">EN</a>
            </div>
            <c:if test="${not empty sessionScope.currentUser}">
                <span class="small text-muted d-none d-md-inline">${sessionScope.currentUser.fullName}</span>
                <a href="auth?action=logout" class="text-decoration-none fw-semibold small text-danger">
                    ${lang == 'BM' ? 'Keluar' : 'Sign out'}
                </a>
            </c:if>
        </div>
    </div>
</nav>