<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Prodavnica Komponenti</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
            <style>
                .sticky-sidebar {
                    position: sticky;
                    top: 20px;
                }

                .product-img {
                    width: 80px;
                    height: auto;
                    border-radius: 8px;
                    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
                }
            </style>
        </head>

        <body class="bg-light">

            <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4 shadow">
                <div class="container-fluid">
                    <a class="navbar-brand" href="#">
                        <i class="bi bi-cpu"></i> ECShop
                    </a>

                    <div class="collapse navbar-collapse" id="navbarContent">
                        <form action="${pageContext.request.contextPath}/proizvodi/lista" method="get"
                            class="d-flex mx-auto w-50">
                            <input class="form-control me-2" type="search" name="search"
                                placeholder="Pretraži (npr. ESP32...)" value="${param.search}">

                        </form>

                        <div class="d-flex">
                            <span class="navbar-text me-3">
                                Ulogovan korisnik: <strong>${username}</strong>
                            </span>
                            <a href="${pageContext.request.contextPath}/odjava" class="btn btn-danger btn-sm">
                                <i class="bi bi-box-arrow-right"></i> Odjavi se
                            </a>
                        </div>
                    </div>
                </div>
            </nav>

            <div class="container-fluid">
                <div class="row px-3">

                    <div class="col-lg-9">
                        <div class="card shadow-sm">
                            <div class="card-header bg-white">
                                <h5 class="mb-0 text-primary">Dostupne komponente</h5>
                            </div>
                            <div class="table-responsive">
                                <table class="table table-striped table-hover align-middle mb-0">
                                    <thead class="table-dark">
                                        <tr>
                                            <th>Slika</th>
                                            <th>
                                                <a href="?search=${param.search}&sort=${param.sort == 'nameAsc' ? 'nameDesc' : 'nameAsc'}"
                                                    class="text-white text-decoration-none">
                                                    Naziv <i
                                                        class="bi ${param.sort == 'nameAsc' ? 'bi-caret-up-fill' : 'bi-caret-down-fill'}"></i>
                                                </a>
                                            </th>
                                            <th>
                                                <a href="?search=${param.search}&sort=${param.sort == 'catAsc' ? 'catDesc' : 'catAsc'}"
                                                    class="text-white text-decoration-none">
                                                    Kategorija <i
                                                        class="bi ${param.sort == 'catAsc' ? 'bi-caret-up-fill' : 'bi-caret-down-fill'}"></i>
                                                </a>
                                            </th>
                                            <th>Opis</th>
                                            <th>
                                                <a href="?search=${param.search}&sort=${param.sort == 'priceAsc' ? 'priceDesc' : 'priceAsc'}"
                                                    class="text-white text-decoration-none">
                                                    Cena <i
                                                        class="bi ${param.sort == 'priceAsc' ? 'bi-caret-up-fill' : 'bi-caret-down-fill'}"></i>
                                                </a>
                                            </th>
                                            <th>Stanje</th>
                                            <th>Akcija</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${proizvodi}" var="p">
                                            <tr>
                                                <td>
                                                    <img src="${pageContext.request.contextPath}${p.imagePath}"
                                                        alt="${p.name}" class="product-img">
                                                </td>
                                                <td><strong>${p.name}</strong></td>
                                                <td>
                                                    <span class="badge bg-info text-dark">
                                                        ${p.category.name}
                                                    </span>
                                                </td>

                                                <td class="small text-muted" style="max-width: 250px;">${p.description}
                                                </td>
                                                <td class="fw-bold text-success">${p.price} RSD</td>
                                                <td>${p.stockQuantity} kom.</td>
                                                <!-- <td>
                                                    <form action="${pageContext.request.contextPath}/korpa/dodaj"
                                                        method="post" class="d-flex gap-1">
                                                        <input type="hidden" name="id" value="${p.id}">
                                                        <input type="number" name="kolicina" value="1" min="1"
                                                            max="${p.stockQuantity}"
                                                            class="form-control form-control-sm" style="width: 60px;">
                                                            
                                                        <button type="submit" class="btn btn-primary btn-sm">
                                                            <i class="bi bi-cart-plus"></i>
                                                        </button>
                                                    </form>
                                                </td> -->
                                                <td>
                                                    <c:set var="vecDodat" value="false" />
                                                    <c:forEach items="${sessionScope.korpa}" var="stavka">
                                                        <c:if test="${stavka.product.id == p.id}">
                                                            <c:set var="vecDodat" value="true" />
                                                        </c:if>
                                                    </c:forEach>

                                                    <div class="d-flex gap-1">
                                                        <c:choose>
                                                            <c:when test="${vecDodat}">
                                                                <button class="btn btn-outline-success btn-sm disabled"
                                                                    title="Već ste dodali ovaj artikal">
                                                                    <i class="bi bi-check-all"></i> U korpi
                                                                </button>
                                                            </c:when>

                                                            <c:when test="${p.stockQuantity <= 0}">
                                                                <span class="badge bg-danger">Nema na stanju</span>
                                                            </c:when>

                                                            <c:otherwise>
                                                                <form
                                                                    action="${pageContext.request.contextPath}/proizvodi/korpa/dodaj"
                                                                    method="post" class="d-flex gap-1">
                                                                    <input type="hidden" name="id" value="${p.id}">
                                                                    <input type="number" name="kolicina" value="1"
                                                                        min="1" max="${p.stockQuantity}"
                                                                        onchange="if(this.value > ${p.stockQuantity}) this.value = ${p.stockQuantity};"
                                                                        class="form-control form-control-sm"
                                                                        style="width: 60px;">

                                                                    <button type="submit"
                                                                        class="btn btn-primary btn-sm">
                                                                        <i class="bi bi-cart-plus"></i>
                                                                    </button>
                                                                </form>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>


                    <div class="col-lg-3">

                        <div class="card shadow-sm sticky-sidebar">
                            <div class="card-header bg-primary text-white">
                                <h5 class="mb-0"><i class="bi bi-cart3"></i> Vaša korpa</h5>
                            </div>
                            <div class="card-body p-0">
                                <c:choose>
                                    <c:when test="${empty sessionScope.korpa}">
                                        <div class="p-4 text-center">
                                            <i class="bi bi-basket2 text-muted" style="font-size: 2rem;"></i>
                                            <p class="text-muted mt-2">Korpa je trenutno prazna.</p>
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <ul class="list-group list-group-flush">
                                            <c:set var="total" value="0" />
                                            <c:forEach items="${sessionScope.korpa}" var="stavka">
                                                <li
                                                    class="list-group-item d-flex justify-content-between align-items-start py-3">
                                                    <div class="ms-2 me-auto">
                                                        <div class="fw-bold">${stavka.product.name}</div>
                                                        <small class="text-muted">${stavka.quantity} kom &times;
                                                            ${stavka.product.price} RSD</small>
                                                    </div>
                                                    <div class="text-end">
                                                        <form action="${pageContext.request.contextPath}/proizvodi/korpa/izbaci"
                                                            method="post">
                                                            <input type="hidden" name="id" value="${stavka.product.id}">
                                                            <button type="submit"
                                                                class="btn btn-outline-danger btn-sm border-0">
                                                                <i class="bi bi-trash"></i>
                                                            </button>
                                                        </form>
                                                        <span class="badge bg-light text-dark rounded-pill">
                                                            ${stavka.quantity * stavka.product.price}
                                                        </span>
                                                    </div>
                                                    <c:set var="total"
                                                        value="${total + (stavka.quantity * stavka.product.price)}" />
                                                </li>
                                            </c:forEach>
                                        </ul>
                                        <div class="p-3 bg-light">
                                            <div class="d-flex justify-content-between align-items-center mb-3">
                                                <span class="h6 mb-0">Ukupno za uplatu:</span>
                                                <span class="h5 mb-0 text-primary fw-bold">${total} RSD</span>
                                            </div>
                                            <form action="${pageContext.request.contextPath}/proizvodi/checkout" method="post">
                                                <button type="submit" class="btn btn-success w-100 shadow-sm">
                                                    <i class="bi bi-check2-circle"></i> Završi kupovinu
                                                </button>
                                            </form>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <div class="card shadow-sm">
                            <div
                                class="card-header bg-dark text-white d-flex justify-content-between align-items-center">
                                <h6 class="mb-0"><i class="bi bi-clock-history"></i> Moje narudžbine</h6>
                                <a href="${pageContext.request.contextPath}/proizvodi/izvestaj/istorija"
                                    class="btn btn-outline-light btn-sm" title="Preuzmi Izvestaj">
                                    <i class="bi bi-file-earmark-pdf"></i> Izvestaj kupovine
                                </a>
                            </div>
                            <div class="card-body p-0">
                                <c:choose>
                                    <c:when test="${empty istorijaNarudzbina}">
                                        <p class="text-muted p-3 text-center small">Još uvek nemate narudžbina.</p>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="list-group list-group-flush"
                                            style="max-height: 300px; overflow-y: auto;">
                                            <c:forEach items="${istorijaNarudzbina}" var="n">
                                                <div class="list-group-item p-2">
                                                    <div class="d-flex justify-content-between align-items-center">
                                                        <span class="badge bg-secondary text-white">#${n.id}</span>
                                                        <small class="text-muted" style="font-size: 0.75rem;">
                                                            ${n.orderDate}
                                                        </small>
                                                    </div>
                                                    <div class="d-flex justify-content-between mt-1">
                                                        <span class="small fw-bold text-success">${n.totalPrice}
                                                            RSD</span>
                                                        <span class="small text-muted">${n.orderItems.size()}
                                                            kom.</span>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                        </div>

                    </div>



                </div>
            </div>
            <script>
                function checkMax(input, max) {
                    if (parseInt(input.value) > max) {
                        alert("Na stanju imamo samo " + max + " komada!");
                        input.value = max;
                    }
                }
            </script>
            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>