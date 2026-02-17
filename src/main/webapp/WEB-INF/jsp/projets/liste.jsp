<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
            <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
                <!DOCTYPE html>
                <html>

                <head>
                    <title>Liste des Projets</title>
                    <meta charset="UTF-8">
                    <!-- Google Fonts -->
                    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                        rel="stylesheet">
                    <!-- Font Awesome -->
                    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"
                        rel="stylesheet">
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
                            max-width: 1200px;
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
                            display: flex;
                            align-items: center;
                            gap: 0.5rem;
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
                            margin: 0 auto;
                            background: white;
                            padding: 1rem;
                            margin-top: 1.5rem;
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

                        /* Header Buttons */
                        .header-actions {
                            display: flex;
                            flex-wrap: wrap;
                            gap: 1rem;
                            margin-bottom: 0.5rem;
                        }

                        .btn-modern {
                            display: inline-flex;
                            align-items: center;
                            gap: 0.5rem;
                            padding: 0.75rem 1.5rem;
                            border-radius: 50px;
                            font-weight: 600;
                            text-decoration: none;
                            color: white;
                            transition: all 0.3s ease;
                            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
                        }

                        .btn-modern:hover {
                            transform: translateY(-2px);
                            box-shadow: 0 8px 15px rgba(0, 0, 0, 0.15);
                            color: white;
                        }

                        .btn-new {
                            background: linear-gradient(135deg, var(--secondary) 0%, #059669 100%);
                        }

                        .btn-domains {
                            background: linear-gradient(135deg, #06b6d4 0%, #0891b2 100%);
                        }

                        .btn-dashboard {
                            background: linear-gradient(135deg, #8b5cf6 0%, #6d28d9 100%);
                        }

                        .btn-admin {
                            background: linear-gradient(135deg, #ec4899 0%, #db2777 100%);
                        }

                        /* Table Buttons */
                        .action-buttons {
                            display: flex;
                            gap: 0.5rem;
                        }

                        .btn-action {
                            text-decoration: none;
                            padding: 6px 12px;
                            border-radius: 6px;
                            font-size: 0.85rem;
                            font-weight: 500;
                            border: none;
                            cursor: pointer;
                            transition: all 0.2s ease;
                            display: inline-flex;
                            align-items: center;
                            gap: 5px;
                            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
                            color: white;
                        }

                        .btn-action:hover {
                            transform: translateY(-1px);
                            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
                        }

                        .btn-detail {
                            background-color: var(--primary);
                        }

                        .btn-detail:hover {
                            background-color: var(--primary-dark);
                        }

                        .btn-edit {
                            background-color: var(--accent);
                            color: white;
                        }

                        .btn-edit:hover {
                            background-color: #d97706;
                        }

                        .btn-delete {
                            background-color: var(--danger);
                        }

                        .btn-delete:hover {
                            background-color: #dc2626;
                        }

                        /* Status Badges */
                        .badge {
                            color: white;
                            display: inline-block;
                            padding: 0.25rem 0.75rem;
                            border-radius: 15px;
                            font-size: 0.85rem;
                            font-weight: 600;
                        }

                        .status-en-cours {
                            background-color: #fef3c7;
                            color: #b45309;
                        }

                        .status-termine {
                            background-color: #d1fae5;
                            color: #065f46;
                        }

                        .status-suspendu {
                            background-color: #f3f4f6;
                            color: #374151;
                        }

                        /* Table */
                        table {
                            width: 100%;
                            border-collapse: collapse;
                            margin: 20px 0;
                        }

                        th,
                        td {
                            padding: 1rem;
                            text-align: left;
                            border-bottom: 1px solid #e5e7eb;
                        }

                        th {
                            background-color: #f9fafb;
                            color: var(--gray);
                            font-weight: 600;
                        }

                        tr:hover {
                            background-color: #f9fafb;
                        }

                        .empty-state {
                            text-align: center;
                            padding: 3rem;
                            color: var(--gray);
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
                                    <button type="submit" class="btn-logout"><i
                                            class="fas fa-sign-out-alt"></i></button>
                                </form>
                            </div>
                        </nav>
                    </div>
                    <div class="container">
                        <h1>📋 Liste des Projets de Recherche</h1>
                        <div class="header-actions">
                            <c:if test="${isCandidate}">
                                <a href="/projets/nouveau" class="btn-modern btn-new">
                                    <i class="fas fa-plus-circle"></i> Nouveau Projet
                                </a>
                            </c:if>
                            <a href="/domaines" class="btn-modern btn-domains">
                                <i class="fas fa-globe-africa"></i> Domaines de recherche
                            </a>
                            <c:if test="${isPrivileged}">
                                <a href="/dashboard" class="btn-modern btn-dashboard">
                                    <i class="fas fa-chart-line"></i> Tableau de Bord
                                </a>
                            </c:if>
                            <c:if test="${isAdmin}">
                                <a href="/administrateur/users" class="btn-modern btn-admin">
                                    <i class="fas fa-users-cog"></i> Admin Utilisateurs
                                </a>
                            </c:if>
                        </div>
                    </div>

                    <c:choose>
                        <c:when test="${empty projets}">
                            <div class="empty-state">
                                <h2>Aucun projet trouvé</h2>
                                <p>Il n'y a actuellement aucun projet dans la base de données.</p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <table class="container">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Titre</th>
                                        <!-- <th>Description</th> -->
                                        <th>Budget (FCFA)</th>
                                        <th>Avancement</th>
                                        <th>Statut</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${projets}" var="projet">
                                        <tr>
                                            <td>${projet.projectId}</td>
                                            <td>${projet.titreProjet}</td>
                                            <!-- <td>${projet.description}</td> -->
                                            <td>
                                                <fmt:formatNumber value="${projet.budgetEstime}" type="number"
                                                    groupingUsed="true" maxFractionDigits="0" /> FCFA
                                            </td>
                                            <td>${projet.niveauAvancement}%</td>
                                            <td>
                                                <span
                                                    class="badge status-${fn:replace(fn:toLowerCase(projet.statutProjet), '_', '-')}">${projet.statutProjet}</span>
                                            </td>
                                            <td>
                                                <div class="action-buttons">
                                                    <a href="/projets/${projet.projectId}" class="btn-action btn-detail"
                                                        title="Voir les détails">
                                                        <i class="fas fa-eye"></i> Détails
                                                    </a>
                                                    <c:if test="${isPrivileged}">
                                                        <a href="/projets/${projet.projectId}/edit"
                                                            class="btn-action btn-edit" title="Modifier">
                                                            <i class="fas fa-edit"></i> Modifier
                                                        </a>
                                                    </c:if>
                                                    <c:if test="${isPrivileged}">
                                                        <form action="/projets/${projet.projectId}/delete" method="POST"
                                                            style="display:inline;">
                                                            <button type="submit" class="btn-action btn-delete"
                                                                onclick="return confirm('Êtes-vous sûr de vouloir supprimer ce projet ?')"
                                                                title="Supprimer">
                                                                <i class="fas fa-trash-alt"></i> Supprimer
                                                            </button>
                                                        </form>
                                                    </c:if>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </c:otherwise>
                    </c:choose>
                    </div>
                </body>

                </html>