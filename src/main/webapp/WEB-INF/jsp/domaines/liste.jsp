<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <!-- Google Fonts -->
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                rel="stylesheet">
            <!-- Font Awesome -->
            <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
            <style>
                :root {
                    --primary: #4e73df;
                    --primary-dark: #224abe;
                    --secondary: #10b981;
                    --accent: #f59e0b;
                    --danger: #ef4444;
                    --dark: #1f2937;
                    --gray: #6b7280;
                    --light-bg: #f3f4f6;
                    --white: #ffffff;
                    --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
                    --radius: 12px;
                }

                body {
                    font-family: 'Inter', sans-serif;
                    margin: 0;
                    padding: 0;
                    background-color: var(--light-bg);
                    color: var(--dark);
                }

                /* Navbar Styles */
                .navbar-container {
                    background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
                    padding: 1rem 2rem;
                    box-shadow: var(--shadow);
                }

                .navbar {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    position: sticky;
                    top: 0;
                    z-index: 100;
                    max-width: 1200px;
                    margin: 0 auto;
                }

                .navbar-brand {
                    font-size: 1.5rem;
                    font-weight: 700;
                    color: white;
                    text-decoration: none;
                    display: flex;
                    align-items: center;
                    gap: 0.5rem;
                }

                .navbar-nav {
                    display: flex;
                    align-items: center;
                    gap: 1.5rem;
                    color: white;
                }

                .nav-link {
                    text-decoration: none;
                    color: rgba(255, 255, 255, 0.9);
                    font-weight: 500;
                    transition: color 0.2s;
                }

                .nav-link:hover {
                    color: white;
                }

                .btn-logout {
                    background-color: rgba(255, 255, 255, 0.2);
                    color: white;
                    border: none;
                    padding: 0.5rem 1rem;
                    border-radius: 8px;
                    font-weight: 600;
                    cursor: pointer;
                    transition: background 0.2s;
                }

                .btn-logout:hover {
                    background-color: rgba(255, 255, 255, 0.3);
                }

                /* Container */
                .container {
                    max-width: 1200px;
                    margin: 2rem auto;
                    background: white;
                    padding: 2rem;
                    border-radius: var(--radius);
                    box-shadow: var(--shadow);
                }

                h1 {
                    color: var(--dark);
                    border-bottom: 2px solid var(--primary);
                    padding-bottom: 1rem;
                    margin-bottom: 2rem;
                    margin-top: 0;
                }

                /* Table Styles */
                .table {
                    width: 100%;
                    border-collapse: collapse;
                    margin-top: 1rem;
                }

                .table th,
                .table td {
                    padding: 1rem;
                    text-align: left;
                    border-bottom: 1px solid #e5e7eb;
                }

                .table th {
                    background-color: #f9fafb;
                    font-weight: 600;
                    color: var(--gray);
                    text-transform: uppercase;
                    font-size: 0.85rem;
                }

                .table tr:hover {
                    background-color: #f9fafb;
                }

                /* Buttons */
                .btn {
                    padding: 0.5rem 1rem;
                    border: none;
                    border-radius: 8px;
                    cursor: pointer;
                    color: white;
                    font-weight: 600;
                    text-decoration: none;
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    font-size: 0.9rem;
                    transition: transform 0.1s;
                }

                .btn:hover {
                    transform: translateY(-1px);
                }

                .btn-warning {
                    background-color: var(--accent);
                    color: white;
                }

                .btn-warning:hover {
                    background-color: #d97706;
                }

                .btn-danger {
                    background-color: var(--danger);
                }

                .btn-danger:hover {
                    background-color: #dc2626;
                }

                .btn-success {
                    background-color: var(--secondary);
                }

                .btn-success:hover {
                    background-color: #059669;
                }

                .btn-secondary {
                    background-color: var(--gray);
                }

                .btn-secondary:hover {
                    background-color: #4b5563;
                }

                .action-cell {
                    display: flex;
                    gap: 0.5rem;
                }
            </style>
        </head>

        <body>
            <!-- Navbar -->
            <div class="navbar-container">
                <nav class="navbar">
                    <a href="/" class="navbar-brand">
                        <i class="fas fa-microscope"></i> ESMT Recherche
                    </a>
                    <div class="navbar-nav">
                        <span>Bonjour, <strong>${nomUser}</strong></span>
                        <a href="/profile" class="nav-link" title="Mon Profil">
                            <i class="fas fa-user-circle"></i> Mon Profil
                        </a>
                        <a href="/projets" class="nav-link">Les Projets</a>
                        <form action="/logout" method="post" style="margin: 0;">
                            <button type="submit" class="btn-logout"><i class="fas fa-sign-out-alt"></i></button>
                        </form>
                    </div>
                </nav>
            </div>

            <div class="container">
                <div style="display: flex; justify-content: space-between; align-items: center;">
                    <h1>📚 Domaines de Recherche</h1>
                    <div>
                        <a href="/projets" class="btn btn-secondary">← Retour aux Projets</a>
                        <c:if test="${isPrivileged}">
                            <a href="/domaines/nouveau" class="btn btn-success">
                                + Nouveau Domaine
                            </a>
                        </c:if>

                        <!-- <a href="/domaines/nouveau" class="logout-btn"
                            style="background-color: #17a2b8; color: white; display: inline-block; margin-left: 10px;">
                            ✚ Nouveau Domaine
                        </a> -->

                    </div>
                </div>

                <c:choose>
                    <c:when test="${empty domaines}">
                        <p style="text-align: center; color: #777; margin-top: 40px;">Aucun domaine de recherche trouvé.
                        </p>
                    </c:when>
                    <c:otherwise>
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Nom</th>
                                    <th>Description</th>
                                    <c:if test="${isPrivileged}">
                                        <th>Actions</th>
                                    </c:if>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${domaines}" var="domaine">
                                    <tr>
                                        <td>${domaine.domaineId}</td>
                                        <td><strong>${domaine.nom}</strong></td>
                                        <td>${domaine.description}</td>
                                        <c:if test="${isPrivileged}">
                                            <td>
                                                <c:if test="${isPrivileged}">
                                                    <div class="action-cell">
                                                        <a href="/domaines/${domaine.domaineId}/edit"
                                                            class="btn btn-warning">Modifier</a>
                                                        <form action="/domaines/${domaine.domaineId}/delete"
                                                            method="POST" style="display:inline;">
                                                            <button type="submit" class="btn btn-danger"
                                                                onclick="return confirm('Êtes-vous sûr ?')">Supprimer</button>
                                                        </form>
                                                    </div>
                                                </c:if>
                                            </td>
                                        </c:if>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>

        </body>

        </html>