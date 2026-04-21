<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Izmena komponente - ChipShop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow">
                <div class="card-header bg-dark text-white d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">Izmena komponente: ${proizvod.name}</h5>
                    <a href="${pageContext.request.contextPath}/admin/proizvodi" class="btn-close btn-close-white"></a>
                </div>
                
                <form action="${pageContext.request.contextPath}/admin/dodajProizvod" method="POST" enctype="multipart/form-data">
                    <div class="card-body">
                        <input type="hidden" name="id" value="${proizvod.id}">

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Naziv</label>
                                <input type="text" name="name" class="form-control" value="${proizvod.name}" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Kategorija</label>
                                <select name="category.id" class="form-control" required>
                                    <c:forEach items="${kategorije}" var="kat">
                                        <option value="${kat.id}" ${kat.id == proizvod.category.id ? 'selected' : ''}>
                                            ${kat.name}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Cena (RSD)</label>
                                <input type="number" step="0.01" name="price" class="form-control" value="${proizvod.price}" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Količina</label>
                                <input type="number" name="stockQuantity" class="form-control" value="${proizvod.stockQuantity}" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold">Trenutna slika</label><br>
                            <c:if test="${not empty proizvod.imagePath}">
                                <img src="${pageContext.request.contextPath}${proizvod.imagePath}" alt="Slika" class="img-thumbnail mb-2" style="height: 100px;">
                            </c:if>
                            <input type="file" name="slikaFajl" class="form-control" accept="image/*">
                            <small class="text-muted">Ostavite prazno ako ne želite da menjate sliku.</small>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold">Opis</label>
                            <textarea name="description" class="form-control" rows="4">${proizvod.description}</textarea>
                        </div>
                    </div>
                    
                    <div class="card-footer bg-light d-flex justify-content-end gap-2">
                        <a href="${pageContext.request.contextPath}/admin/proizvodi" class="btn btn-secondary">Odustani</a>
                        <button type="submit" class="btn btn-primary px-4">Sačuvaj izmene</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>