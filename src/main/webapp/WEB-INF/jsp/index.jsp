<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="fr">

    <head>
        <title>ESMT Recherche | Accueil</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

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
                --dark: #1f2937;
                --gray: #6b7280;
                --light-bg: #f9fafb;
                --white: #ffffff;
                --shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
                --radius: 16px;
            }

            body {
                font-family: 'Inter', sans-serif;
                background-color: var(--light-bg);
                margin: 0;
                padding: 0;
                color: var(--dark);
                overflow-x: hidden;
            }

            /* Navbar */
            .navbar {
                background-color: transparent;
                padding: 1.5rem 2rem;
                display: flex;
                justify-content: space-between;
                align-items: center;
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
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

            /* Hero Section */
            .hero {
                background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
                min-height: 65vh;
                display: flex;
                align-items: center;
                justify-content: center;
                text-align: center;
                color: white;
                padding: 1rem;
                position: relative;
                overflow: hidden;
            }

            /* Decorative Background Shapes */
            .shape {
                position: absolute;
                background: rgba(255, 255, 255, 0.1);
                border-radius: 50%;
                z-index: 0;
            }

            .shape-1 {
                width: 300px;
                height: 300px;
                top: -50px;
                left: -50px;
            }

            .shape-2 {
                width: 500px;
                height: 500px;
                bottom: -100px;
                right: -100px;
            }

            .shape-3 {
                width: 100px;
                height: 100px;
                top: 20%;
                right: 20%;
                background: rgba(255, 255, 255, 0.05);
            }

            .hero-content {
                position: relative;
                z-index: 1;
                max-width: 800px;
            }

            .hero h1 {
                font-size: 3.5rem;
                font-weight: 800;
                margin-bottom: 1.5rem;
                line-height: 1.1;
                letter-spacing: -1px;
            }

            .hero p {
                font-size: 1.25rem;
                margin-bottom: 3rem;
                opacity: 0.9;
                line-height: 1.6;
            }

            /* Buttons */
            .btn-group {
                display: flex;
                gap: 1rem;
                justify-content: center;
            }

            .btn {
                display: inline-flex;
                align-items: center;
                gap: 0.5rem;
                padding: 1rem 2rem;
                border-radius: 50px;
                font-weight: 600;
                text-decoration: none;
                transition: transform 0.2s, box-shadow 0.2s;
                font-size: 1.1rem;
            }

            .btn-primary {
                background-color: white;
                color: var(--primary);
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            }

            .btn-primary:hover {
                transform: translateY(-2px);
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
            }

            .btn-outline {
                background-color: rgba(255, 255, 255, 0.15);
                color: white;
                border: 2px solid rgba(255, 255, 255, 0.3);
                backdrop-filter: blur(5px);
            }

            .btn-outline:hover {
                background-color: rgba(255, 255, 255, 0.25);
                border-color: white;
                transform: translateY(-2px);
            }

            /* Features Section */
            .features {
                padding: 2.5rem 1rem;
                background: white;
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                gap: 2rem;
                max-width: 1200px;
                margin: -5rem auto 0;
                position: relative;
                z-index: 10;
                border-radius: var(--radius);
                box-shadow: var(--shadow);
            }

            .feature-card {
                text-align: center;
                padding: 2rem;
                transition: transform 0.2s;
            }

            .feature-card:hover {
                transform: translateY(-5px);
            }

            .icon-box {
                width: 70px;
                height: 70px;
                background-color: #e0e7ff;
                color: var(--primary);
                border-radius: 20px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 1.75rem;
                margin: 0 auto 1.5rem;
            }

            .feature-title {
                font-size: 1.25rem;
                font-weight: 700;
                margin-bottom: 0.75rem;
            }

            .feature-desc {
                color: var(--gray);
                line-height: 1.6;
            }

            /* Footer */
            footer {
                text-align: center;
                padding: 4rem 2rem 2rem;
                color: var(--gray);
                font-size: 0.9rem;
            }

            @media (max-width: 768px) {
                .hero h1 {
                    font-size: 2.5rem;
                }

                .features {
                    margin-top: 2rem;
                    box-shadow: none;
                    background: transparent;
                }

                .feature-card {
                    background: white;
                    border-radius: var(--radius);
                    box-shadow: var(--shadow);
                }
            }
        </style>
    </head>

    <body>

        <nav class="navbar">
            <a href="/" class="navbar-brand">
                <i class="fas fa-microscope"></i> ESMT Recherche
            </a>
            <a href="/oauth2/authorization/keycloak" class="btn btn-outline"
                style="padding: 0.5rem 1.5rem; font-size: 1rem;"> 🔐 Connexion
            </a>
        </nav>

        <div class="hero">
            <div class="shape shape-1"></div>
            <div class="shape shape-2"></div>
            <div class="shape shape-3"></div>

            <div class="hero-content">
                <h1>Innover, Chercher, <br>Découvrir.</h1>
                <p>La plateforme centralisée pour la gestion des projets de recherche de l'ESMT.<br>
                    Suivez l'avancement, gérez les budgets et collaborez efficacement.</p>

                <div class="btn-group">
                    <a href="/projets" class="btn btn-primary">
                        <i class="fas fa-rocket"></i> Accéder aux Projets
                    </a>
                    <a href="/oauth2/authorization/keycloak" class="btn btn-outline">
                        <i class="fas fa-sign-in-alt"></i> Espace Membre
                    </a>
                </div>
            </div>
        </div>

        <div class="features">
            <div class="feature-card">
                <div class="icon-box">
                    <i class="fas fa-chart-pie"></i>
                </div>
                <div class="feature-title">Tableaux de Bord</div>
                <div class="feature-desc">Visualisez les indicateurs clés de performance et l'état d'avancement des
                    projets en temps réel.</div>
            </div>

            <div class="feature-card">
                <div class="icon-box">
                    <i class="fas fa-users"></i>
                </div>
                <div class="feature-title">Collaboration</div>
                <div class="feature-desc">Gérez facilement les participants, assignez des rôles et suivez la
                    contribution de chacun.</div>
            </div>

            <div class="feature-card">
                <div class="icon-box">
                    <i class="fas fa-shield-alt"></i>
                </div>
                <div class="feature-title">Sécurisé</div>
                <div class="feature-desc">Authentification robuste via Keycloak et gestion granulaire des permissions et
                    accès.</div>
            </div>
        </div>

        <footer>
            <p>&copy; <%= new java.util.Date().getYear() + 1900 %> ESMT Dakar. Tous droits réservés.</p>
        </footer>

    </body>

    </html>