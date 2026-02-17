package com.esmt.m2isi.backendrecherche.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@Entity
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Table(name = "utilisateurs")
public class Utilisateur {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // L'ID unique venant de Keycloak, utilisé pour l'authentification et l'autorisation
    @Column(name = "keycloak_user_id", nullable = false, unique = true)
    private String keycloakUserId;

    @Column(nullable = false)
    private String email;

    private String nom;
    private String prenom;
    private String institution;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "role_id", nullable = false)
    private Role role;

    @Column(name = "date_creation", insertable = false, updatable = false)
//    @Temporal(TemporalType.TIMESTAMP)
    private Date dateCreation;
}
