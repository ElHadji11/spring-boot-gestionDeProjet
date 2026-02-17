package com.esmt.m2isi.backendrecherche.repositories;

import com.esmt.m2isi.backendrecherche.entities.NomRole;
import com.esmt.m2isi.backendrecherche.entities.Utilisateur;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface UtilisateurRepository extends JpaRepository<Utilisateur, Long> {

    Optional<Utilisateur> findByKeycloakUserId(String keycloakUserId);

    Optional<Utilisateur> findByEmail(String email);

    List<Utilisateur> findAllByRoleNomRole(NomRole nomRole);

    // Utile pour savoir si on doit créer l'utilisateur à sa première connexion
    boolean existsByKeycloakUserId(String keycloakUserId);
}
