<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<c:set var="lang" value="${empty sessionScope.lang ? 'EN' : sessionScope.lang}" />
<!DOCTYPE html>
<html>
<head>
    <title>Register - Norma Travel & Tours</title>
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
        .format-hint { font-size: 12px; color: #64748b; }
    </style>
</head>
<body>
    <div class="row g-0">
        <!-- Panel Kiri (Sebiji macam Login) -->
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

        <!-- Panel Kanan (Form Register) -->
        <div class="col-md-7 d-flex flex-column justify-content-center align-items-center p-5 bg-white position-relative">
            <!-- Toggle BM/EN di penjuru atas kanan -->
            <div class="position-absolute top-0 end-0 p-4">
                <div class="btn-group btn-group-sm">
                    <a href="auth?action=lang&set=BM" class="btn ${lang == 'BM' ? 'btn-navy' : 'btn-outline-secondary'}">BM</a>
                    <a href="auth?action=lang&set=EN" class="btn ${lang == 'EN' ? 'btn-navy' : 'btn-outline-secondary'}">EN</a>
                </div>
            </div>

            <div style="width: 100%; max-width: 440px;">
                <div class="small fw-bold mb-1" style="color:#0d9488; letter-spacing:0.06em;">
                    ${lang == 'BM' ? 'PORTAL TEMPAHAN' : 'RESERVATION PORTAL'}
                </div>
                <h2 class="fw-bold mb-1" style="color:#132b4f;">
                    ${lang == 'BM' ? 'Pendaftaran Pelanggan' : 'Customer Registration'}
                </h2>
                <p class="text-muted small mb-4">
                    ${lang == 'BM' ? 'Masukkan maklumat anda untuk mencipta akaun.' : 'Enter your details to create an account.'}
                </p>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger py-2 small">${error}</div>
                </c:if>

                <form action="auth" method="post">
                    <input type="hidden" name="action" value="register">
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">${lang == 'BM' ? 'Nama Penuh' : 'Full Name'}</label>
                        <input type="text" name="fullName" class="form-control" placeholder="e.g. Alya Rahman" required>
                        <div class="format-hint">${lang == 'BM' ? 'Gunakan nama penuh seperti dalam MyKad.' : 'Use your full name as shown on your MyKad.'}</div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">${lang == 'BM' ? 'Emel' : 'Email'}</label>
                        <input type="email" name="email" class="form-control" placeholder="e.g. you@example.com" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">${lang == 'BM' ? 'No. Telefon' : 'Phone No'}</label>
                        <input type="tel" name="phone" class="form-control" placeholder="e.g. 012-3456789"
                               pattern="[0-9]{3}-[0-9]{7,8}" required>
                        <div class="format-hint">Format: 012-3456789</div>
                    </div>
                    <div class="mb-4">
                        <label class="form-label small fw-semibold">${lang == 'BM' ? 'Kata Laluan' : 'Password'}</label>
                        <input type="password" name="password" class="form-control" placeholder="${lang == 'BM' ? 'Minimum 6 aksara' : 'Minimum 6 characters'}"
                               minlength="6" required>
                    </div>
                    <button type="submit" class="btn btn-navy w-100 py-2 mb-3">
                        ${lang == 'BM' ? 'Daftar →' : 'Register →'}
                    </button>
                </form>
                <div class="text-center">
                    <a href="login.jsp" class="text-decoration-none fw-semibold small" style="color:#0d9488;">
                        ${lang == 'BM' ? '← Kembali ke Log Masuk' : '← Back to Sign In'}
                    </a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>