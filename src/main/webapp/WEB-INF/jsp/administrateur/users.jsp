<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <meta charset="UTF-8">
                <title>Administration des utilisateurs</title>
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
                    table {
                        width: 100%;
                        border-collapse: collapse;
                        margin-top: 1rem;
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
                        text-transform: uppercase;
                        font-size: 0.85rem;
                    }

                    tr:hover {
                        background-color: #f9fafb;
                    }

                    /* Badges */
                    .role-badge {
                        padding: 0.25rem 0.75rem;
                        border-radius: 20px;
                        font-size: 0.75rem;
                        font-weight: 700;
                        text-transform: uppercase;
                    }

                    .role-ADMIN {
                        background-color: #fee2e2;
                        color: #b91c1c;
                    }

                    .role-GESTIONNAIRE {
                        background-color: #fef3c7;
                        color: #b45309;
                    }

                    .role-CANDIDAT {
                        background-color: #e0e7ff;
                        color: #4338ca;
                    }

                    /* Alerts */
                    .alert {
                        padding: 1rem;
                        margin-bottom: 1.5rem;
                        border-radius: 8px;
                        font-weight: 500;
                    }

                    .alert-success {
                        background-color: #d1fae5;
                        color: #065f46;
                        border-left: 4px solid var(--secondary);
                    }

                    .alert-danger {
                        background-color: #fee2e2;
                        color: #991b1b;
                        border-left-color: var(--danger-color);
                    }

                    .back-link {
                        display: inline-flex;
                        align-items: center;
                        gap: 0.5rem;
                        color: var(--gray);
                        text-decoration: none;
                        font-weight: 600;
                        margin-bottom: 1.5rem;
                    }

                    .back-link:hover {
                        color: var(--primary);
                    }

                    select {
                        padding: 0.5rem;
                        border: 1px solid #d1d5db;
                        border-radius: 6px;
                        background: white;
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
                    <h1>📋 Liste des Utilisateurs</h1>
                    <a href="/projets" class="back-link"><i class="fas fa-arrow-left"></i> Retour aux projets</a>

                    <c:if test="${param.success}">
                        <div class="alert alert-success">Rôle mis à jour avec succès (Keycloak + Local).</div>
                    </c:if>
                    <c:if test="${param.error == 'self_update'}">
                        <div class="alert alert-danger">Vous ne pouvez pas modifier votre propre rôle.</div>
                    </c:if>
                    <c:if test="${param.error == 'keycloak_error'}">
                        <div class="alert alert-danger">Erreur lors de la mise à jour dans Keycloak. Vérifiez les logs.
                        </div>
                    </c:if>

                    <table>
                        <thead>
                            <tr>
                                <th>Nom Complet</th>
                                <th>Email</th>
                                <th>Rôle Actuel</th>
                                <th>Changer le Rôle</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${users}" var="user">
                                <tr>
                                    <td>${user.prenom} ${user.nom}</td>
                                    <td>${user.email}</td>
                                    <td>
                                        <span class="role-badge role-${user.role.nomRole}">${user.role.nomRole}</span>
                                    </td>
                                    <td>
                                        <c:if test="${user.keycloakUserId != currentUserId}">
                                            <form action="/administrateur/users/${user.id}/role" method="post"
                                                class="role-form">
                                                <div style="display: flex; gap: 10px;">
                                                    <select name="role">
                                                        <c:forEach items="${roles}" var="role">
                                                            <option value="${role}" ${user.role.nomRole==role
                                                                ? 'selected' : '' }>${role}</option>
                                                        </c:forEach>
                                                    </select>
                                                    <button type="submit" class="btn-update">Mettre à jour</button>
                                                </div>
                                            </form>
                                        </c:if>
                                        <c:if test="${user.keycloakUserId == currentUserId}">
                                            <em>(Vous) - Modification impossible</em>
                                        </c:if>
                                    </td>
                                    <td>
                                        -
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>

            </body>

            </html>