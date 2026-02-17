<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>${titrePage}</title>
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
                        max-width: 600px;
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
                        font-size: 1rem;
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
                    <h1>${titrePage}</h1>

                    <c:url value="/domaines" var="postUrl" />
                    <c:if test="${not empty domaine.domaineId}">
                        <c:url value="/domaines/${domaine.domaineId}" var="postUrl" />
                    </c:if>

                    <form:form method="POST" action="${postUrl}" modelAttribute="domaine">
                        <form:hidden path="domaineId" />

                        <div class="form-group">
                            <label for="nom">Nom du Domaine</label>
                            <form:input path="nom" class="form-control" required="required" />
                            <form:errors path="nom" cssClass="error" />
                        </div>

                        <div class="form-group">
                            <label for="description">Description</label>
                            <form:textarea path="description" class="form-control" rows="5" />
                            <form:errors path="description" cssClass="error" />
                        </div>

                        <div style="margin-top: 30px; display: flex; gap: 10px;">
                            <button type="submit" class="btn btn-primary">Enregistrer</button>
                            <a href="/domaines" class="btn btn-secondary">Annuler</a>
                        </div>
                    </form:form>
                </div>

            </body>

            </html>