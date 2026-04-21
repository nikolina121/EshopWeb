<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Pregled narudžbina - Embedded Universe</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
           
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
        </head>

        <body class="bg-light">

            <div class="container-fluid">
                <div class="row">
                    <jsp:include page="sidebar.jsp" />

                    <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">

                        <div
                            class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                            <h1 class="h2 text-dark">Sve narudžbine</h1>
                            <!-- <div class="btn-toolbar mb-2 mb-md-0">
                                <a href="${pageContext.request.contextPath}/admin/izvestaj"
                                    class="btn btn-success shadow-sm">
                                    <i class="bi bi-file-earmark-pdf me-1"></i> Generiši PDF Izveštaj
                                </a>
                            </div> -->
                        </div>

                        <div class="card table-card shadow-sm">
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                    <table class="table table-hover align-middle mb-0">
                                        <thead class="bg-dark text-white">
                                            <tr>
                                                <th class="ps-4">ID</th>
                                                <th>Kupac (Username)</th>
                                                <th>Kontakt podaci</th>
                                                <th>Ukupan iznos</th>
                                                <th>Status</th>
                                                <th>Vreme poručivanja</th>

                                                <th class="text-end pe-4">Akcije</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach items="${narudzbine}" var="n">
                                                <tr>
                                                    <td class="ps-4 text-muted fw-bold">#${n.id}</td>
                                                    <td>
                                                        <div class="fw-bold text-primary">${n.user.username}</div>
                                                    </td>
                                                    <td>
                                                        <small class="d-block text-dark fw-semibold">${n.user.firstName}
                                                            ${n.user.lastName}</small>
                                                        <small class="text-muted"><i class="bi bi-geo-alt"></i>
                                                            ${n.user.address}</small>
                                                        <small class="d-block">${n.user.phone}</small>

                                                    </td>
                                                    <td>
                                                        <span class="fw-bold text-dark">${n.totalPrice} RSD</span>
                                                    </td>
                                                    <td>
                                                        <span
                                                            class="badge bg-success-subtle text-success status-pill rounded-pill">
                                                            Obrađeno
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <span class="fw-bold text-dark">${n.orderDate}</span>

                                                    </td>
                                                    <td class="text-end pe-4">
                                                        <a href="${pageContext.request.contextPath}admin/izvestaj/narudzbina/${n.id}"
                                                            class="btn btn-sm btn-outline-primary">
                                                            <i class="bi bi-eye"></i> Detalji
                                                        </a>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                            <c:if test="${empty narudzbine}">
                                                <tr>
                                                    <td colspan="6" class="text-center py-5 text-muted">
                                                        <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                                        Trenutno nema narudžbina u bazi.
                                                    </td>
                                                </tr>
                                            </c:if>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>

                    </main>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>