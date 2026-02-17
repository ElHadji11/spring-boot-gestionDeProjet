package com.esmt.m2isi.backendrecherche.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.util.List;

@Entity
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Table(name = "projets")
public class Projet {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long projectId;

    @Column(name = "titre_projet", nullable = false)
    private String titreProjet;

    @Column(columnDefinition = "TEXT")
    private String description;

    private String institution;

    @Column(name = "budget_estime")
    private Double budgetEstime;

    @Column(name = "date_debut")
    private LocalDate dateDebut;

    @Column(name = "date_fin")
    private LocalDate dateFin;

    @Column(name = "niveau_avancement")
    private Integer niveauAvancement; // 0 à 100

    @Enumerated(EnumType.STRING)
    @Column(name = "statut_projet")
    private StatutProjet statutProjet;

    // Relation 1: Plusieurs projets appartiennent à un seul Domaine
    @ManyToOne
    @JoinColumn(name = "domaine_id")
    private DomaineRecherche domaine;

    // Relation 2: Le chef de projet (Celui qui a créé le projet)
    @ManyToOne
    @JoinColumn(name = "responsable_id", nullable = false)
    private Utilisateur responsable;

    // Relation 3: Les participants (Many-to-Many)
    // JPA va gérer la table de liaison "participations" automatiquement
    @ManyToMany
    @JoinTable(
            name = "participations",
            joinColumns = @JoinColumn(name = "projet_id"),
            inverseJoinColumns = @JoinColumn(name = "participant_id")
    )
    private List<Utilisateur> participants;
}
