<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Mon Profil</title>
            <meta charset="UTF-8">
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

                label {
                    display: block;
                    margin-bottom: 0.5rem;
                    font-weight: 600;
                    color: var(--dark);
                    font-size: 0.95rem;
                }

                input[type="text"],
                input[type="email"] {
                    width: 100%;
                    padding: 0.75rem;
                    border: 1px solid #d1d5db;
                    border-radius: 8px;
                    box-sizing: border-box;
                    font-family: inherit;
                    font-size: 1rem;
                    transition: border-color 0.2s, box-shadow 0.2s;
                }

                input[type="text"]:focus,
                input[type="email"]:focus {
                    outline: none;
                    border-color: var(--primary);
                    box-shadow: 0 0 0 3px rgba(78, 115, 223, 0.1);
                }

                input[disabled] {
                    background-color: #f3f4f6;
                    cursor: not-allowed;
                    color: var(--gray);
                }

                /* Buttons */
                .btn-primary {
                    background-color: var(--primary);
                    color: white;
                    padding: 0.75rem 1.5rem;
                    border: none;
                    border-radius: 8px;
                    cursor: pointer;
                    font-weight: 600;
                    font-size: 1rem;
                    transition: transform 0.1s;
                }

                .btn-primary:hover {
                    background-color: var(--primary-dark);
                    transform: translateY(-1px);
                }

                .btn-secondary {
                    background-color: var(--gray);
                    color: white;
                    padding: 0.75rem 1.5rem;
                    border: none;
                    border-radius: 8px;
                    cursor: pointer;
                    text-decoration: none;
                    display: inline-flex;
                    align-items: center;
                    gap: 0.5rem;
                    font-weight: 600;
                    font-size: 1rem;
                    transition: background 0.2s;
                }

                .btn-secondary:hover {
                    background-color: #4b5563;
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
            </style>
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
                <a href="/projets" class="btn-secondary" style="margin-bottom: 20px; margin-left: 0;"><i
                        class="fas fa-arrow-left"></i> Retour aux projets</a>

                <c:if test="${param.success}">
                    <div class="alert alert-success">
                        Profil mis à jour avec succès !
                    </div>
                </c:if>

                <form action="/profile" method="post">
                    <!-- Informations non modifiables -->
                    <div class="form-group">
                        <label>ID Keycloak</label>
                        <input type="text" value="${user.keycloakUserId}" disabled
                            style="background-color: #e9ecef; cursor: not-allowed;">
                    </div>

                    <div class="form-group">
                        <label for="prenom">Prénom</label>
                        <input type="text" id="prenom" name="prenom" value="${user.prenom}" required>
                    </div>

                    <div class="form-group">
                        <label for="nom">Nom</label>
                        <input type="text" id="nom" name="nom" value="${user.nom}" required>
                    </div>

                    <div class="form-group">
                        <label for="email">Email</label>
                        <input type="email" id="email" name="email" value="${user.email}" required>
                    </div>

                    <div class="form-group">
                        <label for="institution">Institution</label>
                        <input type="text" id="institution" name="institution" value="${user.institution}"
                            placeholder="Votre institution/organisation">
                    </div>

                    <button type="submit" class="btn-primary">Enregistrer les modifications</button>
                </form>
            </div>

        </body>

        </html>