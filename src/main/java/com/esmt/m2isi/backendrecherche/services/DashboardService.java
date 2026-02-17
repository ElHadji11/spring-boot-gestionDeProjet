package com.esmt.m2isi.backendrecherche.services;

import com.esmt.m2isi.backendrecherche.dtos.DashboardStatsDTO;
import com.esmt.m2isi.backendrecherche.entities.StatutProjet;
import com.esmt.m2isi.backendrecherche.repositories.ProjetRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class DashboardService {
    private final ProjetRepository projetRepository;

//    public DashboardStatsDTO getStatistiques() {
//        // 1. Total
//        long total = projetRepository.count();
//
//        // 2. Par Statut
//        Map<String, Long> parStatut = new HashMap<>();
//        parStatut.put("EN_COURS", projetRepository.countByStatutProjet(StatutProjet.EN_COURS));
//        parStatut.put("TERMINE", projetRepository.countByStatutProjet(StatutProjet.TERMINE));
//        parStatut.put("SUSPENDU", projetRepository.countByStatutProjet(StatutProjet.SUSPENDU));
//
//        // 3. Par Domaine (Transformation de List<Object[]> en Map)
//        Map<String, Long> parDomaine = new HashMap<>();
//        List<Object[]> rawDomaineStats = projetRepository.countProjetsParDomaine();
//        for (Object[] row : rawDomaineStats) {
//            parDomaine.put((String) row[0], (Long) row[1]);
//        }
//
//        // 4. Budget Par Domaine
//        Map<String, Double> budgetDomaine = new HashMap<>();
//        List<Object[]> rawBudgetStats = projetRepository.sumBudgetParDomaine();
//        for (Object[] row : rawBudgetStats) {
//            // Attention aux types de retour de SUM() selon la BDD
//            String domaine = (String) row[0];
//            Double budget = (row[1] != null) ? ((Number) row[1]).doubleValue() : 0.0;
//            budgetDomaine.put(domaine, budget);
//        }
//
//        return DashboardStatsDTO.builder()
//                .nombreTotalProjets(total)
//                .projetsParStatut(parStatut)
//                .projetsParDomaine(parDomaine)
//                .budgetParDomaine(budgetDomaine)
//                .build();
//    }

    public DashboardStatsDTO getStatistiques() {
        // 1. Total
        long total = projetRepository.count();

        // 6. Moyenne
        Double moyenne = projetRepository.getMoyenneAvancement();
        if (moyenne == null) moyenne = 0.0; // Éviter le null si 0 projets

        // Helper pour convertir List<Object[]> en Map
        Map<String, Long> parDomaine = convertirEnMapCount(projetRepository.countProjetsParDomaine());
        Map<String, Long> parStatut = convertirEnMapCount(projetRepository.countProjetsParStatut());
        Map<String, Long> parParticipant = convertirEnMapCount(projetRepository.countProjetsParParticipant());

        // Cas particulier pour le budget (Double)
        Map<String, Double> budgetDomaine = new HashMap<>();
        for (Object[] row : projetRepository.sumBudgetParDomaine()) {
            budgetDomaine.put((String) row[0], (Double) row[1]);
        }

        return DashboardStatsDTO.builder()
                .nombreTotalProjets(total)
                .tauxMoyenAvancement(Math.round(moyenne * 100.0) / 100.0) // Arrondi 2 chiffres
                .projetsParDomaine(parDomaine)
                .projetsParStatut(parStatut)
                .projetsParParticipant(parParticipant)
                .budgetParDomaine(budgetDomaine)
                .build();
    }

    // Petite méthode utilitaire pour éviter de répéter le code
    private Map<String, Long> convertirEnMapCount(List<Object[]> rawData) {
        Map<String, Long> map = new HashMap<>();
        for (Object[] row : rawData) {
            String key = row[0].toString(); // Nom du domaine, statut, ou email
            Long value = (Long) row[1];     // Le count
            map.put(key, value);
        }
        return map;
    }
}
