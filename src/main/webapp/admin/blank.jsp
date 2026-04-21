<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>EShop admin panel</title>

            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">

            <style>
                .sidebar {
                    min-height: 100vh;
                    box-shadow: inset -1px 0 0 rgba(0, 0, 0, .1);
                }

                .nav-link {
                    color: #adb5bd;
                    font-weight: 500;
                    padding: 0.8rem 1rem;
                }

                .nav-link:hover,
                .nav-link.active {
                    color: #fff;
                    background: rgba(255, 255, 255, 0.1);
                    border-radius: 5px;
                }

                .card-stat {
                    border: none;
                    border-radius: 15px;
                    transition: transform 0.2s;
                }

                .card-stat:hover {
                    transform: translateY(-5px);
                }
            </style>

        </head>

        <body>
            <div class="container-fluid">
                <div class="row">
                    <jsp:include page="sidebar.jsp" />

                    <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 bg-light">
                        ovde ide sadrzaj
                    </main>
                </div>
            </div>

        </body>

        </html>