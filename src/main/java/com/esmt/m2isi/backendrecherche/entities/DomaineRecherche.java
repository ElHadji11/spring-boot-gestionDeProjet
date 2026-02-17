package com.esmt.m2isi.backendrecherche.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Data @NoArgsConstructor @AllArgsConstructor
@Table(name = "domaines_recherche")
public class DomaineRecherche {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long domaineId;

    @Column(nullable = false, unique = true)
    private String nom;

    @Column(columnDefinition = "TEXT")
    private String description;
}
