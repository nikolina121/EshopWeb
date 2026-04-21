<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Panel korisnici</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">

            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

        </head>

        <body>
            <div class="container-fluid">
                <div class="row">
                    <jsp:include page="sidebar.jsp" />
                    <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 bg-light">
                        <div
                            class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                            <h1 class="h2">Upravljanje korisnicima</h1>
                        </div>

                        <div class="card shadow-sm border-0">
                            <div class="card-body p-0">
                                <table class="table table-hover align-middle mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th class="ps-4">Ime i Prezime</th>
                                            <th>Username</th>
                                            <th>Kontakt (Tel/Adresa)</th>
                                            <th>Uloga</th>
                                            <th class="text-end pe-4">Akcija</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${sviKorisnici}" var="u">
                                            <tr>
                                                <td class="ps-4">
                                                    <div class="fw-bold">${u.firstName} ${u.lastName}</div>
                                                </td>
                                                <td><span class="text-muted">@</span>${u.username}</td>
                                                <td>
                                                    <small class="d-block">${u.phone}</small>
                                                    <small class="text-muted">${u.address}</small>
                                                </td>
                                                <td>
                                                    <span
                                                        class="badge ${u.role == 'ADMIN' ? 'bg-primary' : 'bg-secondary'}">
                                                        ${u.role}
                                                    </span>
                                                </td>
                                                <td class="text-end pe-4">
                                                    <c:if test="${u.role != 'ADMIN'}">
                                                        <form action="/admin/postaviAdmina" method="POST"
                                                            style="display:inline;">
                                                            <input type="hidden" name="userId" value="${u.id}">
                                                            <button type="submit"
                                                                class="btn btn-sm btn-outline-warning">
                                                                Promoviši u Admina
                                                            </button>
                                                        </form>
                                                    </c:if>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </main>
                </div>
            </div>
        </body>

        </html>