<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">

            <title>Upravljanje komponentama</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">

            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

        </head>

        <body class="bg-light">
            <div class="container-fluid">
                <div class="row">
                    <jsp:include page="sidebar.jsp" />

                    <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
                        <div class="d-flex justify-content-between align-items-center pt-3 pb-2 mb-3 border-bottom">
                            <h2>Magacin komponenti</h2>
                            <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalDodaj">
                                <i class="bi bi-plus-circle me-1"></i> Dodaj novu
                            </button>
                        </div>

                        <div class="card shadow-sm">
                            <div class="card-body p-0">
                                <table class="table table-hover mb-0">
                                    <thead class="table-dark">
                                        <tr>
                                            <th>ID</th>
                                            <th>Naziv</th>
                                            <th>Cena</th>
                                            <th>Stanje</th>
                                            <th class="text-end">Izmeni</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${proizvodi}" var="p">
                                            <tr>
                                                <td>#${p.id}</td>
                                                <td><strong>${p.name}</strong></td>
                                                <td>${p.price} RSD</td>
                                                <td><span
                                                        class="badge ${p.stockQuantity < 5 ? 'bg-danger' : 'bg-success'}">${p.stockQuantity}
                                                        kom</span></td>
                                                <td class="text-end">
                                                    <a href="/admin/izmeni/${p.id}"
                                                        class="btn btn-sm btn-outline-secondary"><i
                                                            class="bi bi-pencil"></i></a>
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

            <div class="modal fade" id="modalDodaj" tabindex="-1">
                <div class="modal-dialog modal-lg">
                    <form action="${pageContext.request.contextPath}/admin/dodajProizvod" method="POST"
                        class="modal-content" enctype="multipart/form-data" class="modal-content">
                        <div class="modal-header bg-primary text-white">
                            <h5 class="modal-title">Nova komponenta</h5>
                            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Naziv komponente</label>
                                    <input type="text" name="name" class="form-control" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Kategorija</label>
                                    <select name="category.id" class="form-control" required>
                                        <option value="">Izaberi kategoriju...</option>
                                        <c:forEach items="${kategorije}" var="kat">
                                            <option value="${kat.id}">${kat.name}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Cena (RSD)</label>
                                    <input type="number" step="0.01" name="price" class="form-control" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Količina na stanju</label>
                                    <input type="number" name="stockQuantity" class="form-control" required>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Izaberite sliku komponente</label>
                                <input type="file" name="slikaFajl" class="form-control" accept="image/*">
                            </div>


                            <div class="mb-3">
                                <label class="form-label">Putanja do slike (URL ili naziv)</label>
                                <input type="text" name="imagePath" class="form-control"
                                    placeholder="npr. /images/chip.png">
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Opis komponente</label>
                                <textarea name="description" class="form-control" rows="3"></textarea>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Odustani</button>
                            <button type="submit" class="btn btn-primary">Sačuvaj komponentu</button>
                        </div>
                    </form>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            <script>function confirmDelete(id) { if (confirm('Obrisati komponentu?')) window.location.href = '/admin/obrisi/' + id; }</script>
        </body>

        </html>