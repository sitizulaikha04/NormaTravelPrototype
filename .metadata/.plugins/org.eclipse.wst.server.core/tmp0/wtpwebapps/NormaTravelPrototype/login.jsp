<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<c:set var="lang" value="${empty sessionScope.lang ? 'EN' : sessionScope.lang}" />
<!DOCTYPE html>
<html>
<head>
    <title>Sign In - Norma Travel & Tours</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body { background: #f8fafc; font-family: 'Segoe UI', system-ui, sans-serif; color: #132b4f; margin: 0; }
        .left-panel {
            position: relative;
            min-height: 100vh;
            padding: 56px;
            color: #fff;
            background: linear-gradient(145deg, rgba(19, 43, 79, 0.90), rgba(13, 148, 136, 0.72)),
                        url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1200&q=80') center/cover no-repeat;
            overflow: hidden;
        }
        .brand-logo {
            width: 36px; height: 36px; background: #fff; color: #132b4f;
            font-weight: 800; border-radius: 9px; display: inline-flex;
            align-items: center; justify-content: center; margin-right: 10px;
        }
        .glass-card {
            background: rgba(255, 255, 255, 0.12);
            backdrop-filter: blur(8px);
            border: 1px solid rgba(255, 255, 255, 0.22);
            border-radius: 12px;
            padding: 16px 18px;
        }
        .route-pill {
            display: inline-block;
            background: rgba(255, 255, 255, 0.16);
            border: 1px solid rgba(255, 255, 255, 0.28);
            border-radius: 999px;
            padding: 5px 14px;
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 0.04em;
        }
        .btn-navy { background: #132b4f; color: #fff; font-weight: 600; border-radius: 8px; }
        .btn-navy:hover { background: #0d1f3a; color: #fff; }
        .form-control { border-radius: 8px; padding: 10px 14px; border-color: #cbd5e1; }
        .form-control:focus { border-color: #0d9488; box-shadow: 0 0 0 0.2rem rgba(13,148,136,0.15); }
    </style>
</head>
<body>
    <div class="row g-0">
        <!-- Panel Kiri (Lebih Alive) -->
        <div class="col-md-5 left-panel d-flex flex-column justify-content-between">
            <div class="d-flex align-items-center fw-bold fs-5">
                <span class="brand-logo">N</span> Norma Travel &amp; Tours
            </div>

            <div class="my-auto py-4">
                <div class="route-pill mb-3">
                    KUALA TERENGGANU
                </div>
                <h1 class="display-5 fw-bold mb-3">
                    ${lang == 'BM' ? 'Perjalanan anda bermula di sini.' : 'Your journey starts here.'}
                </h1>
                <p class="opacity-90 fs-6 mb-4" style="max-width: 380px;">
                    ${lang == 'BM' ? 'Sewa kenderaan dan pakej pelancongan pulau — semua diurus dengan mudah di satu tempat.' : 'Vehicles, island tours, and every detail in between. All in one place.'}
                </p>

            </div>

            <div class="small opacity-75">
                © 2026 Norma Travel &amp; Tours · Malaysia
            </div>
        </div>

        <!-- Panel Kanan (Form Login) -->
        <div class="col-md-7 d-flex flex-column justify-content-center align-items-center p-5 bg-white position-relative">
            <!-- Toggle BM/EN di penjuru atas kanan -->
            <div class="position-absolute top-0 end-0 p-4">
                <div class="btn-group btn-group-sm">
                    <a href="auth?action=lang&set=BM" class="btn ${lang == 'BM' ? 'btn-navy' : 'btn-outline-secondary'}">BM</a>
                    <a href="auth?action=lang&set=EN" class="btn ${lang == 'EN' ? 'btn-navy' : 'btn-outline-secondary'}">EN</a>
                </div>
            </div>

            <div style="width: 100%; max-width: 400px;">
                <div class="small fw-bold mb-1" style="color:#0d9488; letter-spacing:0.06em;">
                    ${lang == 'BM' ? 'PORTAL TEMPAHAN' : 'RESERVATION PORTAL'}
                </div>
                <h2 class="fw-bold mb-1" style="color:#132b4f;">
                    ${lang == 'BM' ? 'Selamat kembali' : 'Welcome back'}
                </h2>
                <p class="text-muted mb-4">
                    ${lang == 'BM' ? 'Log masuk untuk mengakses ruang kerja anda.' : 'Sign in to access your workspace.'}
                </p>

                <c:if test="${not empty error}"><div class="alert alert-danger py-2 small">${error}</div></c:if>
                <c:if test="${not empty msg}"><div class="alert alert-success py-2 small">${msg}</div></c:if>

                <form action="auth" method="post">
                    <input type="hidden" name="action" value="login">
                    <div class="mb-3">
                        <label class="form-label fw-semibold small">${lang == 'BM' ? 'Emel' : 'Email'}</label>
                        <input type="email" name="email" class="form-control" placeholder="you@example.com" required>
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-semibold small">${lang == 'BM' ? 'Kata Laluan' : 'Password'}</label>
                        <input type="password" name="password" class="form-control" placeholder="${lang == 'BM' ? 'Masukkan kata laluan' : 'Enter your password'}" required>
                    </div>
                    <button type="submit" class="btn btn-navy w-100 py-2 mb-3">
                        ${lang == 'BM' ? 'Log Masuk →' : 'Sign In →'}
                    </button>
                </form>
                <div class="text-center">
                    <a href="register.jsp" class="text-decoration-none fw-semibold small" style="color:#0d9488;">
                        ${lang == 'BM' ? 'Daftar Akaun Pelanggan' : 'Create Customer Account'}
                    </a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>