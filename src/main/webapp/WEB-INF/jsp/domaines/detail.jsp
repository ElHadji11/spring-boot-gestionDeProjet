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
                .navbar {
                    background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
                    padding: 1rem 2rem;
                    box-shadow: var(--shadow);
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    position: sticky;
                    top: 0;
                    z-index: 100;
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

                /* Container and Detail Styles */
                .container {
                    max-width: 800px;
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
                    margin-top: 0;
                    margin-bottom: 2rem;
                }

                .detail-group {
                    margin-bottom: 1.5rem;
                }

                .detail-label {
                    font-weight: 600;
                    color: var(--gray);
                    font-size: 0.9rem;
                    text-transform: uppercase;
                    margin-bottom: 0.5rem;
                }

                .detail-value {
                    padding: 1rem;
                    background: var(--light-bg);
                    border-radius: 8px;
                    border: 1px solid #e5e7eb;
                    color: var(--dark);
                    font-weight: 500;
                }

                /* Buttons */
                .btn {
                    display: inline-block;
                    padding: 0.75rem 1.5rem;
                    border-radius: 8px;
                    font-weight: 600;
                    text-decoration: none;
                    transition: transform 0.2s;
                    cursor: pointer;
                    border: none;
                }

                .btn:hover {
                    transform: translateY(-1px);
                }

                .btn-secondary {
                    background: var(--gray);
                    color: white;
                }

                .btn-warning {
                    background: var(--accent);
                    color: white;
                }

                .btn-danger {
                    background: var(--danger);
                    color: white;
                }
            </style>
        </head>

        <body>
            <!-- Navbar -->
            <nav class="navbar">
                <a href="/" class="navbar-brand">
                    <i class="fas fa-microscope"></i> ESMT Recherche
                </a>
                <div class="navbar-nav">
                    <span>Bonjour, <strong>${nomUser}</strong></span>
                    <a href="/projets" class="nav-link">Les Projets</a>
                    <form action="/logout" method="post" style="margin: 0;">
                        <button type="submit" class="btn-logout"><i class="fas fa-sign-out-alt"></i></button>
                    </form>
                </div>
            </nav>

            <div class="container">
                <h1>Détail du Domaine : ${domaine.nom}</h1>

                <div class="detail-group">
                    <span class="detail-label">ID :</span>
                    <div class="detail-value">${domaine.domaineId}</div>
                </div>

                <div class="detail-group">
                    <span class="detail-label">Nom :</span>
                    <div class="detail-value">${domaine.nom}</div>
                </div>

                <div class="detail-group">
                    <span class="detail-label">Description :</span>
                    <div class="detail-value">${domaine.description}</div>
                </div>

                <div style="margin-top: 30px;">
                    <a href="/domaines" class="btn btn-secondary">Retour à la liste</a>
                    <c:if test="${isPrivileged}">
                        <a href="/domaines/${domaine.domaineId}/edit" class="btn btn-warning">Modifier</a>
                        <form action="/domaines/${domaine.domaineId}/delete" method="POST" style="display:inline;">
                            <button type="submit" class="btn btn-danger text-white"
                                onclick="return confirm('Êtes-vous sûr ?')">Supprimer</button>
                        </form>
                    </c:if>
                </div>
            </div>

        </body>

        </html>