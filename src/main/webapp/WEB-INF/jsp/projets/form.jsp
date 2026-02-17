<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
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
                        max-width: 800px;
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
                        max-width: 800px;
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

                    /* Form Styles */
                    .form-group {
                        margin-bottom: 1.5rem;
                    }

                    .form-group label {
                        display: block;
                        margin-bottom: 0.5rem;
                        font-weight: 600;
                        color: var(--dark);
                        font-size: 0.95rem;
                    }

                    .form-control {
                        width: 100%;
                        padding: 0.75rem;
                        border: 1px solid #d1d5db;
                        border-radius: 8px;
                        box-sizing: border-box;
                        /* Important fix */
                        font-family: inherit;
                        font-size: 1rem;
                        transition: border-color 0.2s, box-shadow 0.2s;
                    }

                    .form-control:focus {
                        outline: none;
                        border-color: var(--primary);
                        box-shadow: 0 0 0 3px rgba(78, 115, 223, 0.1);
                    }

                    .error {
                        color: var(--danger);
                        font-size: 0.875rem;
                        margin-top: 0.25rem;
                        display: block;
                    }

                    /* Buttons */
                    .btn {
                        padding: 0.75rem 1.5rem;
                        border: none;
                        border-radius: 8px;
                        cursor: pointer;
                        color: white;
                        font-weight: 600;
                        text-decoration: none;
                        display: inline-block;
                        transition: transform 0.1s, box-shadow 0.1s;
                    }

                    .btn:hover {
                        transform: translateY(-1px);
                        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
                    }

                    .btn-primary {
                        background-color: var(--primary);
                    }

                    .btn-primary:hover {
                        background-color: var(--primary-dark);
                    }

                    .btn-secondary {
                        background-color: var(--gray);
                    }

                    .btn-secondary:hover {
                        background-color: #4b5563;
                    }

                    /* Clean up Choices.js if needed or leave it */
                    .choices__inner {
                        border-radius: 8px !important;
                        background-color: white !important;
                        border: 1px solid #d1d5db !important;
                    }
                </style>
                <!-- Choices.js for better multi-select -->
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/choices.js/public/assets/styles/choices.min.css" />
                <script src="https://cdn.jsdelivr.net/npm/choices.js/public/assets/scripts/choices.min.js"></script>
            </head>

            <body>
                <div class="navbar-container">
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
                </div>

                <div class="container">
                    <h1>${titrePage}</h1>

                    <c:url value="/projets" var="postUrl" />
                    <c:if test="${not empty projet.projectId}">
                        <c:url value="/projets/${projet.projectId}" var="postUrl" />
                    </c:if>

                    <form:form method="POST" action="${postUrl}" modelAttribute="projet">
                        <form:hidden path="projectId" />

                        <div class="form-group">
                            <label for="titreProjet">Titre du Projet</label>
                            <form:input path="titreProjet" class="form-control" required="required" />
                            <form:errors path="titreProjet" cssClass="error" />
                        </div>

                        <div class="form-group">
                            <label for="domaine">Domaine de Recherche</label>
                            <form:select path="domaine" class="form-control" required="required">
                                <form:option value="" label="-- Sélectionner le domaine --" />
                                <form:options items="${domaines}" itemValue="domaineId" itemLabel="nom" />
                            </form:select>
                            <form:errors path="domaine" cssClass="error" />
                        </div>

                        <div class="form-group">
                            <label for="institution">Institution / Laboratoire</label>
                            <form:input path="institution" class="form-control" required="required"
                                placeholder="ex: ESMT, Laboratoire TIC" />
                            <form:errors path="institution" cssClass="error" />
                        </div>

                        <div class="form-group">
                            <label for="description">Description</label>
                            <form:textarea path="description" class="form-control" rows="5" required="required" />
                            <form:errors path="description" cssClass="error" />
                        </div>

                        <div class="form-group">
                            <label for="budgetEstime">Budget Estimé (FCFA)</label>
                            <form:input path="budgetEstime" type="number" step="1000" class="form-control" />
                        </div>

                        <div class="form-group" style="display: flex; gap: 20px;">
                            <div style="flex: 1;">
                                <label for="dateDebut">Date de Début</label>
                                <form:input path="dateDebut" type="date" class="form-control" />
                            </div>
                            <div style="flex: 1;">
                                <label for="dateFin">Date de Fin</label>
                                <form:input path="dateFin" type="date" class="form-control" />
                            </div>
                        </div>

                        <%-- Champs visibles uniquement en mode édition (si ID existe) --%>
                            <c:if test="${not empty projet.projectId}">
                                <div class="form-group">
                                    <label for="niveauAvancement">Niveau d'avancement (%)</label>
                                    <form:input path="niveauAvancement" type="number" min="0" max="100"
                                        class="form-control" />
                                </div>

                                <div class="form-group">
                                    <label for="statutProjet">Statut</label>
                                    <form:select path="statutProjet" class="form-control">
                                        <form:options items="${statuts}" />
                                    </form:select>
                                </div>

                                <div class="form-group">
                                    <label for="participants">Participants</label>
                                    <form:select id="participants-select" path="participants" class="form-control"
                                        multiple="true" style="height: 150px;">
                                        <form:options items="${allUsers}" itemValue="id" itemLabel="email" />
                                    </form:select>
                                </div>
                            </c:if>

                            <div style="margin-top: 30px; display: flex; gap: 10px;">
                                <button type="submit" class="btn btn-primary">Enregistrer</button>
                                <a href="/projets" class="btn btn-secondary">Annuler</a>
                            </div>
                    </form:form>
                </div>

                </div>

                <script>
                    document.addEventListener('DOMContentLoaded', function () {
                        const element = document.getElementById('participants-select');
                        if (element) {
                            const choices = new Choices(element, {
                                removeItemButton: true,
                                placeholder: true,
                                placeholderValue: 'Sélectionner des participants',
                                searchPlaceholderValue: 'Rechercher...'
                            });
                        }
                    });
                </script>
            </body>

            </html>