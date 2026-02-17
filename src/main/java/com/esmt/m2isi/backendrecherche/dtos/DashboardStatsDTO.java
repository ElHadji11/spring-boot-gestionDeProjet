package com.esmt.m2isi.backendrecherche.dtos;
import lombok.Builder;
import lombok.Data;
import java.util.Map;
@Data
@Builder
public class DashboardStatsDTO {
    private long nombreTotalProjets;
    private double tauxMoyenAvancement;

    private Map<String, Long> projetsParDomaine;
    private Map<String, Long> projetsParStatut;
    private Map<String, Double> budgetParDomaine;
    private Map<String, Long> projetsParParticipant;

}
