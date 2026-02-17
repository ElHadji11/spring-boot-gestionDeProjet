package com.esmt.m2isi.backendrecherche.repositories;

import com.esmt.m2isi.backendrecherche.entities.Projet;
import com.esmt.m2isi.backendrecherche.entities.StatutProjet;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface ProjetRepository extends JpaRepository<Projet, Long> {
    // 1. Pour le Candidat : "Visualiser uniquement ses propres projets" [cite: 53]
    // On cherche les projets où il est responsable OU participant
    @Query("SELECT DISTINCT p FROM Projet p LEFT JOIN p.participants part WHERE p.responsable.keycloakUserId = :userId OR part.keycloakUserId = :userId")
    List<Projet> findAllByUtilisateurId(@Param("userId") String userId);

    // 2. Pour les Statistiques : "Nombre de projets par domaine" [cite: 144]
    // long countByDomaine_Nom(String nomDomaine);

    List<Projet> findByStatutProjet(StatutProjet statut);

    // 3. Pour les Statistiques : "Répartition par statut" [cite: 145]
    long countByStatutProjet(StatutProjet statut);

    // 4. Pour le calcul du "Budget total par domaine" [cite: 147]
    // @Query("SELECT SUM(p.budgetEstime) FROM Projet p WHERE p.domaine.nom =
    // :nomDomaine")
    // Double sumBudgetByDomaine(String nomDomaine);

    // 4. Stats : Nombre de projets par domaine [cite: 144]
    @Query("SELECT p.domaine.nom, COUNT(p) FROM Projet p GROUP BY p.domaine.nom")
    List<Object[]> countProjetsParDomaine();

    // stats

    // 3. Répartition par Statut
    @Query("SELECT p.statutProjet, COUNT(p) FROM Projet p GROUP BY p.statutProjet")
    List<Object[]> countProjetsParStatut();

    // 4. Nombre de projets par Participant (Top 10)
    // Attention : On compte les participants directs ET le responsable
    @Query("SELECT u.email, COUNT(p) FROM Projet p JOIN p.participants u GROUP BY u.email ORDER BY COUNT(p) DESC")
    List<Object[]> countProjetsParParticipant();

    // 5. Budget total par Domaine
    @Query("SELECT p.domaine.nom, SUM(p.budgetEstime) FROM Projet p GROUP BY p.domaine.nom")
    List<Object[]> sumBudgetParDomaine();

    // 6. Taux moyen d'avancement global
    // 6. Taux moyen d'avancement global
    @Query("SELECT AVG(p.niveauAvancement) FROM Projet p")
    Double getMoyenneAvancement();

    // 7. Evolution temporelle (Nombre de projets par année de début)
    @Query("SELECT YEAR(p.dateDebut), COUNT(p) FROM Projet p GROUP BY YEAR(p.dateDebut) ORDER BY YEAR(p.dateDebut)")
    List<Object[]> countProjetsParAnnee();

    // 8. Avancement moyen par Domaine
    @Query("SELECT p.domaine.nom, AVG(p.niveauAvancement) FROM Projet p GROUP BY p.domaine.nom")
    List<Object[]> avgAvancementParDomaine();

    // --- VARIANTES POUR CANDIDAT (Filtrées par User ID) ---

    // 1. Nombre total de projets pour l'utilisateur
    @Query("SELECT COUNT(DISTINCT p) FROM Projet p LEFT JOIN p.participants part WHERE p.responsable.keycloakUserId = :userId OR part.keycloakUserId = :userId")
    long countByUtilisateurId(@Param("userId") String userId);

    // 2. Moyenne d'avancement pour l'utilisateur
    @Query("SELECT AVG(p.niveauAvancement) FROM Projet p LEFT JOIN p.participants part WHERE p.responsable.keycloakUserId = :userId OR part.keycloakUserId = :userId")
    Double getMoyenneAvancementByUtilisateurId(@Param("userId") String userId);

    // 3. Projets par Domaine pour l'utilisateur
    @Query("SELECT p.domaine.nom, COUNT(DISTINCT p) FROM Projet p LEFT JOIN p.participants part WHERE (p.responsable.keycloakUserId = :userId OR part.keycloakUserId = :userId) GROUP BY p.domaine.nom")
    List<Object[]> countProjetsParDomaineByUtilisateurId(@Param("userId") String userId);

    // 4. Projets par Statut pour l'utilisateur
    @Query("SELECT p.statutProjet, COUNT(DISTINCT p) FROM Projet p LEFT JOIN p.participants part WHERE (p.responsable.keycloakUserId = :userId OR part.keycloakUserId = :userId) GROUP BY p.statutProjet")
    List<Object[]> countProjetsParStatutByUtilisateurId(@Param("userId") String userId);

    // 5. Budget par Domaine pour l'utilisateur
    @Query("SELECT p.domaine.nom, SUM(p.budgetEstime) FROM Projet p LEFT JOIN p.participants part WHERE (p.responsable.keycloakUserId = :userId OR part.keycloakUserId = :userId) GROUP BY p.domaine.nom")
    List<Object[]> sumBudgetParDomaineByUtilisateurId(@Param("userId") String userId);

    // 6. Evolution temporelle pour l'utilisateur
    @Query("SELECT YEAR(p.dateDebut), COUNT(DISTINCT p) FROM Projet p LEFT JOIN p.participants part WHERE (p.responsable.keycloakUserId = :userId OR part.keycloakUserId = :userId) GROUP BY YEAR(p.dateDebut) ORDER BY YEAR(p.dateDebut)")
    List<Object[]> countProjetsParAnneeByUtilisateurId(@Param("userId") String userId);

    // 7. Participants dans les projets de l'utilisateur (Top 10)
    @Query("SELECT u.email, COUNT(DISTINCT p) FROM Projet p JOIN p.participants u LEFT JOIN p.participants part WHERE (p.responsable.keycloakUserId = :userId OR part.keycloakUserId = :userId) GROUP BY u.email ORDER BY COUNT(DISTINCT p) DESC")
    List<Object[]> countProjetsParParticipantByUtilisateurId(@Param("userId") String userId);

    // 8. Avancement moyen par Domaine pour l'utilisateur
    @Query("SELECT p.domaine.nom, AVG(p.niveauAvancement) FROM Projet p LEFT JOIN p.participants part WHERE (p.responsable.keycloakUserId = :userId OR part.keycloakUserId = :userId) GROUP BY p.domaine.nom")
    List<Object[]> avgAvancementParDomaineByUtilisateurId(@Param("userId") String userId);
}
