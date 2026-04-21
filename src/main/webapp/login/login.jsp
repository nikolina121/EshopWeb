<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>E-Komponente | Dobrodošli</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <style>
                body {
                    background-color: #f8f9fa;
                }

                .hero-section {
                    background: #212529;
                    color: white;
                    padding: 60px 0;
                }

                .card {
                    border: none;
                    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
                }
            </style>
        </head>

        <body>

            <div class="hero-section text-center">
                <div class="container">
                    <h1 class="display-4">Embedded Universe</h1>
                    <p class="lead">Lansirajte svoje ideje u svemir. Kompletna rešenja za vaše embedded projekte. 🚀</p>
                </div>
            </div>

            <div class="container mt-5">
                <div class="row justify-content-center align-items-start g-4">

                    <div class="col-md-5 col-lg-4">
                        <div class="card p-4 shadow-sm border-0 bg-light">
                            <h3 class="fw-bold">Prijava</h3>
                            <p class="text-muted">Već imate nalog?</p>
                            <form action="${pageContext.request.contextPath}/login" method="POST">
                                <div class="mb-3">
                                    <label class="form-label">Korisničko ime</label>
                                    <input type="text" name="username" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Lozinka</label>
                                    <input type="password" name="password" class="form-control" required>
                                </div>
                                <button type="submit" class="btn btn-primary w-100 shadow-sm">Uloguj se</button>
                            </form>

                            <c:if test="${param.logout != null}">
                                <div class="alert alert-info mt-3 mb-0 alert-dismissible fade show" role="alert">
                                    Uspešno ste se odjavili.
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"
                                        aria-label="Close"></button>
                                </div>
                            </c:if>

                            <c:if test="${param.error != null}">
                                <div class="alert alert-danger mt-3 mb-0 alert-dismissible fade show" role="alert">
                                    Neispravno korisničko ime ili lozinka!
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"
                                        aria-label="Close"></button>
                                </div>
                            </c:if>
                        </div>
                    </div>

                    <div class="col-md-7 col-lg-5">
                        <div class="card p-4 border-primary shadow-sm">
                            <h3 class="fw-bold text-primary">Novi korisnik?</h3>
                            <p class="text-muted">Kreirajte nalog za kupovinu.</p>
                            <form action="${pageContext.request.contextPath}/register" method="POST">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Ime</label>
                                        <input type="text" name="firstName" class="form-control" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label">Prezime</label>
                                        <input type="text" name="lastName" class="form-control" required>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Adresa isporuke</label>
                                    <input type="text" name="address" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Broj telefona</label>
                                    <input type="tel" name="phone" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Korisničko ime</label>
                                    <input type="text" name="username" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Lozinka</label>
                                    <input type="password" name="password" class="form-control" required>
                                </div>
                                <input type="hidden" name="role" value="USER">
                                <button type="submit" class="btn btn-outline-primary w-100 shadow-sm">Registruj
                                    se</button>
                            </form>

                                <c:if test="${not empty poruka_register}">
                                    <div class="alert alert-success mt-3 mb-0 alert-dismissible fade show" role="alert">
                                        ${poruka_register}
                                        <button type="button" class="btn-close" data-bs-dismiss="alert"
                                            aria-label="Close"></button>
                                    </div>
                                </c:if>
                                <c:if test="${not empty greska_register}">
                                    <div class="alert alert-danger mt-3 mb-0 alert-dismissible fade show" role="alert">
                                        ${greska_register}
                                        <button type="button" class="btn-close" data-bs-dismiss="alert"
                                            aria-label="Close"></button>
                                    </div>
                                </c:if>
                        </div>
                    </div>
                </div>
            </div>
            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>
</html>
