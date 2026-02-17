<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
            <!DOCTYPE html>
            <html lang="fr">

            <head>
                <title>Tableau de Bord | ESMT Recherche</title>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">

                <!-- Google Fonts -->
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                    rel="stylesheet">
                <!-- Font Awesome -->
                <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
                <!-- Chart.js -->
                <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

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
                        background-color: var(--light-bg);
                        margin: 0;
                        padding: 0;
                        color: var(--dark);
                    }

                    /* Navbar */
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
                        max-width: 1400px;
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
                    .dashboard-container {
                        max-width: 1400px;
                        margin: 2rem auto;
                        padding: 0 1.5rem;
                    }

                    .page-header {
                        margin-bottom: 2rem;
                    }

                    .page-title {
                        font-size: 1.8rem;
                        font-weight: 700;
                        color: var(--dark);
                        margin: 0;
                    }

                    .page-subtitle {
                        font-size: 0.95rem;
                        color: var(--gray);
                        margin-top: 0.5rem;
                    }

                    /* Stats Cards */
                    .stats-overview {
                        display: grid;
                        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                        gap: 1.5rem;
                        margin-bottom: 2rem;
                    }

                    .stat-card {
                        background: var(--white);
                        border-radius: var(--radius);
                        padding: 1.5rem;
                        box-shadow: var(--shadow);
                        display: flex;
                        align-items: center;
                        gap: 1.5rem;
                        transition: transform 0.2s;
                    }

                    .stat-card:hover {
                        transform: translateY(-2px);
                    }

                    .stat-icon-wrapper {
                        width: 60px;
                        height: 60px;
                        border-radius: 50%;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-size: 1.5rem;
                    }

                    .icon-blue {
                        background-color: #e0e7ff;
                        color: var(--primary);
                    }

                    .icon-green {
                        background-color: #d1fae5;
                        color: var(--secondary);
                    }

                    .icon-orange {
                        background-color: #fef3c7;
                        color: var(--accent);
                    }

                    .stat-content h3 {
                        margin: 0;
                        font-size: 0.9rem;
                        text-transform: uppercase;
                        letter-spacing: 0.5px;
                        color: var(--gray);
                        font-weight: 600;
                    }

                    .stat-content .value {
                        font-size: 2rem;
                        font-weight: 800;
                        color: var(--dark);
                        margin: 0.25rem 0 0 0;
                    }

                    /* Charts Grid */
                    .charts-section {
                        display: grid;
                        grid-template-columns: repeat(2, 1fr);
                        gap: 1.5rem;
                        margin-bottom: 2rem;
                    }

                    .chart-card {
                        background: var(--white);
                        border-radius: var(--radius);
                        padding: 1.5rem;
                        box-shadow: var(--shadow);
                        height: 400px;
                        /* Fixed height for consistency */
                        display: flex;
                        flex-direction: column;
                    }

                    .chart-header {
                        margin-bottom: 1rem;
                        display: flex;
                        justify-content: space-between;
                        align-items: center;
                    }

                    .chart-title {
                        font-size: 1.1rem;
                        font-weight: 700;
                        color: var(--dark);
                        margin: 0;
                    }

                    .chart-canvas-wrapper {
                        flex-grow: 1;
                        position: relative;
                        width: 100%;
                        height: 100%;
                    }

                    /* Utilities */
                    .btn-back {
                        display: inline-flex;
                        align-items: center;
                        gap: 0.5rem;
                        color: var(--gray);
                        text-decoration: none;
                        font-weight: 500;
                        margin-bottom: 1rem;
                    }

                    .btn-back:hover {
                        color: var(--primary);
                    }

                    @media (max-width: 992px) {
                        .charts-section {
                            grid-template-columns: 1fr;
                        }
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

                <!-- Main Content -->
                <div class="dashboard-container">
                    <a href="/projets" class="btn-back" style="color: var(--primary);"><i class="fas fa-arrow-left"></i>
                        Retour à la liste</a>

                    <div class="page-header" style="text-align: center; margin-bottom: 3rem;">
                        <h1 class="page-title" style="font-size: 2.5rem; color: var(--primary-dark);">Tableau de Bord
                        </h1>
                        <p class="page-subtitle" style="font-size: 1.1rem; color: var(--gray);">Vue d'ensemble des
                            indicateurs de performance de la recherche.</p>
                        <div
                            style="width: 60px; height: 4px; background: var(--accent); margin: 1rem auto; border-radius: 2px;">
                        </div>
                    </div>

                    <!-- 1. Key Metrics Cards -->
                    <div class="stats-overview">
                        <!-- Total Projets -->
                        <div class="stat-card">
                            <div class="stat-icon-wrapper icon-blue">
                                <i class="fas fa-folder-open"></i>
                            </div>
                            <div class="stat-content">
                                <h3>Total Projets</h3>
                                <p class="value">${nombreProjets}</p>
                            </div>
                        </div>

                        <!-- Global Budget -->
                        <c:set var="totalBudget" value="0" />
                        <c:forEach items="${statsBudget}" var="row">
                            <c:set var="totalBudget" value="${totalBudget + row[1]}" />
                        </c:forEach>
                        <div class="stat-card">
                            <div class="stat-icon-wrapper icon-orange">
                                <i class="fas fa-coins"></i>
                            </div>
                            <div class="stat-content">
                                <h3>Budget Global</h3>
                                <p class="value">
                                    <fmt:formatNumber value="${totalBudget}" type="number" groupingUsed="true"
                                        maxFractionDigits="0" />
                                    <span style="font-size: 1rem; color: #9ca3af; font-weight: 500;">FCFA</span>
                                </p>
                            </div>
                        </div>

                        <!-- Global Avancement -->
                        <div class="stat-card">
                            <div class="stat-icon-wrapper icon-green">
                                <i class="fas fa-chart-line"></i>
                            </div>
                            <div class="stat-content">
                                <h3>Avancement Moyen</h3>
                                <p class="value">${moyenneAvancement}<span style="font-size: 1.2rem;">%</span></p>
                            </div>
                        </div>
                    </div>

                    <!-- 2. Distributions (Row 1) -->
                    <div class="charts-section">
                        <!-- Graph 1: Projets par Domaine -->
                        <div class="chart-card">
                            <div class="chart-header">
                                <h2 class="chart-title">Projets par Domaine</h2>
                            </div>
                            <div class="chart-canvas-wrapper">
                                <canvas id="chartDomaine"></canvas>
                            </div>
                        </div>

                        <!-- Graph 2: Répartition par Statut -->
                        <div class="chart-card">
                            <div class="chart-header">
                                <h2 class="chart-title">Répartition par Statut</h2>
                            </div>
                            <div class="chart-canvas-wrapper">
                                <canvas id="chartStatut"></canvas>
                            </div>
                        </div>
                    </div>

                    <!-- 3. Evolution & Workload (Row 2) -->
                    <div class="charts-section">
                        <!-- Graph 3: Evolution Temporelle -->
                        <div class="chart-card">
                            <div class="chart-header">
                                <h2 class="chart-title">Évolution Temporelle (par année)</h2>
                            </div>
                            <div class="chart-canvas-wrapper">
                                <canvas id="chartEvolution"></canvas>
                            </div>
                        </div>

                        <!-- Graph 4: Charge Participants (Top 10) -->
                        <div class="chart-card">
                            <div class="chart-header">
                                <h2 class="chart-title">Charge des Participants</h2>
                            </div>
                            <div class="chart-canvas-wrapper">
                                <canvas id="chartParticipants"></canvas>
                            </div>
                        </div>
                    </div>

                    <!-- 4. Advanced Metrics (Row 3) -->
                    <div class="charts-section">
                        <!-- Graph 5: Budget par Domaine -->
                        <div class="chart-card">
                            <div class="chart-header">
                                <h2 class="chart-title">Budget Total par Domaine</h2>
                            </div>
                            <div class="chart-canvas-wrapper">
                                <canvas id="chartBudget"></canvas>
                            </div>
                        </div>

                        <!-- Graph 6: Avancement Moyen par Domaine -->
                        <div class="chart-card">
                            <div class="chart-header">
                                <h2 class="chart-title">Taux Moyen d'Avancement par Domaine</h2>
                            </div>
                            <div class="chart-canvas-wrapper">
                                <canvas id="chartAvancementDomaine"></canvas>
                            </div>
                        </div>
                    </div>

                </div>

                <script>
                    // Global Chart Defaults
                    Chart.defaults.font.family = "'Inter', sans-serif";
                    Chart.defaults.color = '#6b7280';

                    // Colors
                    const palette = ['#4f46e5', '#3b82f6', '#10b981', '#f59e0b', '#ef4444', '#8b5cf6', '#ec4899', '#6366f1'];

                    // --- Data Preparation ---

                    // 1. Domaines
                    const labelsDomaine = [<c:forEach items="${statsDomaine}" var="row">"${row[0]}",</c:forEach>];
                    const dataDomaine = [<c:forEach items="${statsDomaine}" var="row">${row[1]},</c:forEach>];

                    // 2. Statuts
                    const labelsStatut = [<c:forEach items="${statsStatut}" var="row">"${row[0]}",</c:forEach>];
                    const dataStatut = [<c:forEach items="${statsStatut}" var="row">${row[1]},</c:forEach>];

                    // 3. Evolution
                    const labelsEvolution = [<c:forEach items="${statsEvolution}" var="row">"${row[0]}",</c:forEach>];
                    const dataEvolution = [<c:forEach items="${statsEvolution}" var="row">${row[1]},</c:forEach>];

                    // 4. Participants
                    const labelsParticipants = [<c:forEach items="${statsParticipants}" var="row">"${row[0]}",</c:forEach>];
                    const dataParticipants = [<c:forEach items="${statsParticipants}" var="row">${row[1]},</c:forEach>];

                    // 5. Budget
                    const labelsBudget = [<c:forEach items="${statsBudget}" var="row">"${row[0]}",</c:forEach>];
                    const dataBudget = [<c:forEach items="${statsBudget}" var="row">${row[1]},</c:forEach>];

                    // 6. Avancement par Domaine
                    const labelsAvancement = [<c:forEach items="${statsAvancementDomaine}" var="row">"${row[0]}",</c:forEach>];
                    const dataAvancement = [<c:forEach items="${statsAvancementDomaine}" var="row">${row[1]},</c:forEach>];

                    // --- Chart Rendering ---

                    // Graph 1: Domaines (Doughnut)
                    new Chart(document.getElementById('chartDomaine'), {
                        type: 'doughnut',
                        data: {
                            labels: labelsDomaine,
                            datasets: [{
                                data: dataDomaine,
                                backgroundColor: palette,
                                borderWidth: 0
                            }]
                        },
                        options: {
                            maintainAspectRatio: false,
                            plugins: {
                                legend: { position: 'right' }
                            }
                        }
                    });

                    // Graph 2: Statuts (Pie)
                    new Chart(document.getElementById('chartStatut'), {
                        type: 'pie',
                        data: {
                            labels: labelsStatut,
                            datasets: [{
                                data: dataStatut,
                                backgroundColor: ['#10b981', '#f59e0b', '#ef4444'], // Green, Orange, Red
                                borderWidth: 0
                            }]
                        },
                        options: {
                            maintainAspectRatio: false,
                            plugins: {
                                legend: { position: 'right' }
                            }
                        }
                    });

                    // Graph 3: Evolution (Line)
                    new Chart(document.getElementById('chartEvolution'), {
                        type: 'line',
                        data: {
                            labels: labelsEvolution,
                            datasets: [{
                                label: 'Nouveaux Projets',
                                data: dataEvolution,
                                borderColor: '#4f46e5',
                                backgroundColor: 'rgba(79, 70, 229, 0.1)',
                                tension: 0.4,
                                fill: true
                            }]
                        },
                        options: {
                            maintainAspectRatio: false,
                            scales: {
                                y: { beginAtZero: true, ticks: { precision: 0 } },
                                x: { grid: { display: false } }
                            }
                        }
                    });

                    // Graph 4: Participants (Horizontal Bar)
                    new Chart(document.getElementById('chartParticipants'), {
                        type: 'bar',
                        data: {
                            labels: labelsParticipants,
                            datasets: [{
                                label: 'Projets Assignés',
                                data: dataParticipants,
                                backgroundColor: '#8b5cf6',
                                borderRadius: 4
                            }]
                        },
                        options: {
                            indexAxis: 'y',
                            maintainAspectRatio: false,
                            scales: {
                                x: { beginAtZero: true, ticks: { precision: 0 } },
                                y: { grid: { display: false } }
                            }
                        }
                    });

                    // Graph 5: Budget (Bar)
                    new Chart(document.getElementById('chartBudget'), {
                        type: 'bar',
                        data: {
                            labels: labelsBudget,
                            datasets: [{
                                label: 'Budget (FCFA)',
                                data: dataBudget,
                                backgroundColor: '#f59e0b',
                                borderRadius: 4
                            }]
                        },
                        options: {
                            maintainAspectRatio: false,
                            scales: {
                                y: {
                                    beginAtZero: true,
                                    grid: { borderDash: [2, 4] }
                                },
                                x: { grid: { display: false } }
                            },
                            plugins: {
                                tooltip: {
                                    callbacks: {
                                        label: (ctx) => ctx.formattedValue + ' FCFA'
                                    }
                                }
                            }
                        }
                    });

                    // Graph 6: Avancement moyen (Bar)
                    new Chart(document.getElementById('chartAvancementDomaine'), {
                        type: 'bar',
                        data: {
                            labels: labelsAvancement,
                            datasets: [{
                                label: 'Avancement Moyen (%)',
                                data: dataAvancement,
                                backgroundColor: '#10b981',
                                borderRadius: 4
                            }]
                        },
                        options: {
                            maintainAspectRatio: false,
                            scales: {
                                y: {
                                    beginAtZero: true,
                                    max: 100,
                                    grid: { borderDash: [2, 4] }
                                },
                                x: { grid: { display: false } }
                            }
                        }
                    });

                </script>
            </body>

            </html>