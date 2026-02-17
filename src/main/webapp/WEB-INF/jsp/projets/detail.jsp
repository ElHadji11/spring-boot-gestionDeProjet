<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
            <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
                <!DOCTYPE html>
                <html>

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

                    /* Container */
                    .container {
                        max-width: 900px;
                        margin: 2rem auto;
                        background: white;
                        padding: 2.5rem;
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

                    .detail-section {
                        margin: 2rem 0;
                        padding: 1.5rem;
                        background: #f8f9fa;
                        border-left: 4px solid var(--primary);
                        border-radius: 4px;
                    }

                    .detail-section h3 {
                        margin-top: 0;
                        color: var(--primary);
                        margin-bottom: 1rem;
                    }

                    .detail-row {
                        display: flex;
                        margin: 10px 0;
                        padding: 10px 0;
                        border-bottom: 1px solid #e5e7eb;
                    }

                    .detail-row:last-child {
                        border-bottom: none;
                    }

                    .detail-label {
                        font-weight: 600;
                        width: 220px;
                        color: var(--gray);
                    }

                    .detail-value {
                        flex: 1;
                        color: var(--dark);
                    }

                    /* Status Badges */
                    .status-badge {
                        display: inline-block;
                        padding: 5px 15px;
                        border-radius: 20px;
                        font-size: 0.9em;
                        font-weight: 600;
                        text-transform: uppercase;
                    }

                    .status-en-cours {
                        background: #fef3c7;
                        color: #b45309;
                    }

                    .status-termine {
                        background: #d1fae5;
                        color: #065f46;
                    }

                    .status-suspendu {
                        background: #f3f4f6;
                        color: #374151;
                    }

                    /* Progress Bar */
                    .progress-bar {
                        width: 100%;
                        height: 24px;
                        background: #e5e7eb;
                        border-radius: 12px;
                        overflow: hidden;
                    }

                    .progress-fill {
                        height: 100%;
                        background: linear-gradient(90deg, var(--primary), var(--primary-dark));
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        color: white;
                        font-weight: 600;
                        font-size: 0.85rem;
                        transition: width 0.3s ease;
                    }

                    /* Buttons */
                    .btn {
                        display: inline-block;
                        padding: 0.8rem 1.6rem;
                        color: white;
                        text-decoration: none;
                        border-radius: 8px;
                        margin-top: 2rem;
                        transition: all 0.2s;
                        font-weight: 600;
                        margin-right: 0.5rem;
                        border: none;
                        cursor: pointer;
                    }

                    .btn:hover {
                        transform: translateY(-1px);
                    }

                    .btn-secondary {
                        background: var(--gray);
                    }

                    .btn-secondary:hover {
                        background: #4b5563;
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
                        <h1>📋 Détail du Projet</h1>

                        <div class="detail-section">
                            <h3>Informations Générales</h3>
                            <div class="detail-row">
                                <span class="detail-label">Titre du projet :</span>
                                <span class="detail-value"><strong>${projet.titreProjet}</strong></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Domaine :</span>
                                <span class="detail-value">
                                    <c:choose>
                                        <c:when test="${not empty projet.domaine}">
                                            ${projet.domaine.nom}
                                        </c:when>
                                        <c:otherwise>Non spécifié</c:otherwise>
                                    </c:choose>
                                </span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Institution :</span>
                                <span class="detail-value">${projet.institution}</span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Responsable :</span>
                                <span class="detail-value">
                                    <c:choose>
                                        <c:when test="${not empty projet.responsable}">
                                            ${projet.responsable.prenom} ${projet.responsable.nom}
                                        </c:when>
                                        <c:otherwise>Non assigné</c:otherwise>
                                    </c:choose>
                                </span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Statut :</span>
                                <span class="detail-value">
                                    <span
                                        class="status-badge status-${fn:replace(fn:toLowerCase(projet.statutProjet), '_', '-')}">
                                        ${projet.statutProjet}
                                    </span>
                                </span>
                            </div>
                        </div>

                        <div class="detail-section">
                            <h3>Description</h3>
                            <p>${projet.description}</p>
                        </div>

                        <div class="detail-section">
                            <h3>Participants</h3>
                            <div class="detail-value">
                                <ul style="list-style: none; padding: 0;">
                                    <c:forEach items="${projet.participants}" var="p">
                                        <li
                                            style="margin-bottom: 5px; display: flex; align-items: center; justify-content: space-between; background: #f1f2f6; padding: 5px 10px; border-radius: 4px;">
                                            <span>👤 ${p.prenom} ${p.nom} (${p.email})</span>
                                            <c:if test="${isPrivileged}">
                                                <form action="/projets/${projet.projectId}/participants/delete"
                                                    method="post" style="margin: 0;">
                                                    <input type="hidden" name="userId" value="${p.id}" />
                                                    <button type="submit"
                                                        style="background: none; border: none; cursor: pointer; color: #dc3545;">✖</button>
                                                </form>
                                            </c:if>
                                        </li>
                                    </c:forEach>
                                    <c:if test="${empty projet.participants}">
                                        <li>Aucun participant ajouté.</li>
                                    </c:if>
                                </ul>
                            </div>
                        </div>

                        <div class="detail-section">
                            <h3>Budget et Planification</h3>
                            <div class="detail-row">
                                <span class="detail-label">Budget estimé :</span>
                                <span class="detail-value"><strong>
                                        <fmt:formatNumber value="${projet.budgetEstime}" type="number"
                                            groupingUsed="true" maxFractionDigits="0" /> FCFA
                                    </strong></span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Date de début :</span>
                                <span class="detail-value">${projet.dateDebut}</span>
                            </div>
                            <div class="detail-row">
                                <span class="detail-label">Date de fin prévue :</span>
                                <span class="detail-value">${projet.dateFin}</span>
                            </div>
                        </div>

                        <div class="detail-section">
                            <h3>Avancement du Projet</h3>
                            <div class="progress-bar">
                                <div class="progress-fill" style="width: ${projet.niveauAvancement}%;">
                                    ${projet.niveauAvancement}%
                                </div>
                            </div>
                        </div>

                        <div style="text-align: center; margin-top: 40px;">
                            <a href="/projets" class="btn btn-secondary">← Retour à la liste</a>
                        </div>
                    </div>
                </body>

                </html>