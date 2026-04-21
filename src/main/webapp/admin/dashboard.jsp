<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>EShop admin panel</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    </head>

    <body>
        <div class="container-fluid">
            <div class="row">
                <jsp:include page="sidebar.jsp" />

                <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 bg-light">
                    <div class="d-flex justify-content-between align-items-center pt-3 pb-2 mb-3 border-bottom">
                        <h2>Dashboard</h2>
                    </div>

                    <div class="row mb-4">
                        <div class="col-md-4">
                            <div
                                class="card card-stat bg-white p-3 shadow-sm border-start border-primary border-5">
                                <small class="text-muted text-uppercase fw-bold">Ukupno artikala</small>
                                <h3 class="fw-bold">${ukupnoProizvoda}</h3>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div
                                class="card card-stat bg-white p-3 shadow-sm border-start border-warning border-5">
                                <small class="text-muted text-uppercase fw-bold">Kritične zalihe (< 5)</small>
                                        <h3 class="fw-bold text-danger">${kriticno}</h3>
                            </div>
                        </div>
                    </div>
                    <div class="row mt-4">
                        <div class="col-md-3">
                            <div class="card bg-primary text-white shadow-sm border-0">
                                <div class="card-body">
                                    <small>Ukupno narudžbina</small>
                                    <h2 class="fw-bold">${ukupnoNarudzbina}</h2>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-3">
                            <div class="card bg-info text-white shadow-sm border-0">
                                <div class="card-body">
                                    <small>Narudžbine (ovaj mesec)</small>
                                    <h2 class="fw-bold">${narudzbineOvajMesec}</h2>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row mt-4">
                        <div class="col-md-3">
                            <div class="card shadow-sm border border-success border-opacity-25"
                                style="background: linear-gradient(135deg, #ffffff 0%, #f0fdf4 100%); border-radius: 12px;">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div>
                                            <small class="text-success text-uppercase fw-semibold"
                                                style="letter-spacing: 1px;">Promet (Mesec)</small>
                                            <h3 class="fw-bold mb-0 mt-1 text-dark">
                                                <fmt:formatNumber value="${novacOvajMesec}" type="number"
                                                    maxFractionDigits="2" />
                                                <span style="font-size: 0.9rem; font-weight: normal;">RSD</span>
                                            </h3>
                                        </div>
                                        <div class="text-success opacity-75">
                                            <i class="bi bi-cash-stack fs-1"></i>
                                        </div>
                                    </div>
                                    <div class="mt-2" style="font-size: 0.8rem;">
                                        <span
                                            class="badge bg-success bg-opacity-10 text-success border border-success border-opacity-10">
                                            <i class="bi bi-calendar3 me-1"></i> Aktuelni obračun
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card shadow-sm border border-success border-opacity-25"
                                style="background: linear-gradient(135deg, #ffffff 0%, #f1fcf4 100%); border-radius: 12px;">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div>
                                            <small class="text-success text-uppercase fw-semibold"
                                                style="letter-spacing: 1px;">Promet ove nedelje</small>
                                            <h2 class="fw-bold mb-0 mt-1 text-dark">
                                                ${not empty prometOveNedelje ? prometOveNedelje : '0.00'} <span
                                                    style="font-size: 0.9rem;">RSD</span>
                                            </h2>
                                        </div>
                                        <div class="text-success opacity-75">
                                            <i class="bi bi-calendar-check fs-1"></i>
                                        </div>
                                    </div>
                                    <div class="mt-2 text-muted" style="font-size: 0.8rem;">
                                        <i class="bi bi-info-circle me-1"></i>
                                        Računa se od ponedeljka: <strong>${datumPonedeljka}</strong>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row mt-4">
                        <div class="col-md-3">
                            <div class="card bg-white shadow-sm border border-warning border-opacity-25"
                                style="border-radius: 12px;">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div>
                                            <small class="text-warning text-uppercase fw-semibold"
                                                style="letter-spacing: 1px;">Best Seller</small>
                                            <h5 class="fw-bold mb-0 mt-1 text-dark">
                                                ${not empty najprodavanijiProizvod ? najprodavanijiProizvod.name
                                                : 'Nema prodaje'}
                                            </h5>
                                        </div>
                                        <i class="bi bi-star-fill fs-1 text-warning opacity-75"></i>
                                    </div>
                                    <c:if test="${not empty najprodavanijiProizvod}">
                                        <div class="mt-2">
                                            <span class="badge bg-light text-dark border">
                                                ID: #${najprodavanijiProizvod.id}
                                            </span>
                                        </div>
                                    </c:if>
                                </div>
                            </div>
                        </div>

                    </div>
                    <div class="row mt-4">

                        <div class="col-md-3">
                            <div class="card shadow-sm border border-info border-opacity-25"
                                style="background: linear-gradient(135deg, #ffffff 0%, #e0f7fa 100%);">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div>
                                            <small class="text-info text-uppercase fw-semibold"
                                                style="letter-spacing: 1px;">Broj registrovanih
                                                korisnika</small>
                                            <h2 class="fw-bold mb-0 mt-1 text-dark">${ukupnoKorisnika}</h2>
                                        </div>
                                        <i class="bi bi-people-fill fs-1 text-info opacity-75"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </main>
            </div>
        </div>
    </body>
</html>