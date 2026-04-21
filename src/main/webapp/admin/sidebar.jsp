<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <nav class="col-md-3 col-lg-2 d-md-block bg-dark sidebar collapse shadow">
            <div class="position-sticky pt-3">
                <div class="px-3 mb-4 border-bottom pb-3">
                    <h5 class="text-primary fw-bold mb-2">EShop <span class="text-white">Admin Panel</span></h5>

                    <div class="d-flex align-items-center text-white" style="gap: 5px; font-size: 0.95rem;">
                        <i class="bi bi-person-circle text-white-50"></i>
                        <span>Ulogovan:</span>
                        <span class="fw-bold">
                            ${pageContext.request.userPrincipal.name}
                        </span>
                    </div>
                </div>
                <ul class="nav flex-column px-2">
                    <li class="nav-item">
                        <a class="nav-link ${pageContext.request.requestURI.contains('dashboard') ? 'active' : ''}"
                            href="${pageContext.request.contextPath}/admin/panel">
                            <i class="bi bi-speedometer2 me-2"></i> Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${pageContext.request.requestURI.contains('proizvodi') ? 'active' : ''}"
                            href="${pageContext.request.contextPath}/admin/komponente">
                            <i class="bi bi-cpu me-2"></i> Komponente
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${pageContext.request.requestURI.contains('narudzbine') ? 'active' : ''}"
                            href="${pageContext.request.contextPath}/admin/narudzbine">
                            <i class="bi bi-receipt me-2"></i> Narudžbine
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${pageContext.request.requestURI.contains('korisnici') ? 'active' : ''}"
                            href="${pageContext.request.contextPath}/admin/korisnici">
                            <i class="bi bi-people me-2"></i> Korisnici
                        </a>
                    </li>
                    <li class="nav-item border-top mt-3 pt-3">
                        <a class="nav-link text-danger" href="${pageContext.request.contextPath}/odjava">
                            <i class="bi bi-box-arrow-left me-2"></i> Odjavi se
                        </a>
                    </li>
                </ul>
            </div>
        </nav>