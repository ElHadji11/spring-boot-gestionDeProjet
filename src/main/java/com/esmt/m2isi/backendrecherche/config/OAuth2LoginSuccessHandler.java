package com.esmt.m2isi.backendrecherche.config;

import com.esmt.m2isi.backendrecherche.entities.NomRole;
import com.esmt.m2isi.backendrecherche.entities.Role;
import com.esmt.m2isi.backendrecherche.entities.Utilisateur;
import com.esmt.m2isi.backendrecherche.repositories.RoleRepository;
import com.esmt.m2isi.backendrecherche.repositories.UtilisateurRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.security.oauth2.core.oidc.user.OidcUser;
import org.springframework.security.web.authentication.SimpleUrlAuthenticationSuccessHandler;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.util.Date;

/**
 * Gestionnaire appelé après une authentification OAuth2 réussie.
 * Synchronise automatiquement l'utilisateur dans la base de données locale.
 */
@Component
@RequiredArgsConstructor
public class OAuth2LoginSuccessHandler extends SimpleUrlAuthenticationSuccessHandler {

    private final UtilisateurRepository utilisateurRepository;
    private final RoleRepository roleRepository;

    @Override
    public void onAuthenticationSuccess(HttpServletRequest request, HttpServletResponse response,
            Authentication authentication) throws IOException, ServletException {

        System.out.println("=== OAuth2LoginSuccessHandler APPELÉ ===");
        System.out.println("Principal type: " + authentication.getPrincipal().getClass().getName());

        if (authentication.getPrincipal() instanceof OidcUser oidcUser) {
            String keycloakUserId = oidcUser.getSubject(); // ID unique de l'utilisateur
            String email = oidcUser.getEmail();

            System.out.println("User ID Keycloak: " + keycloakUserId);
            System.out.println("Email: " + email);

            // Vérifier si l'utilisateur existe déjà en base
            boolean exists = utilisateurRepository.existsByKeycloakUserId(keycloakUserId);
            System.out.println("Utilisateur existe en base ? " + exists);

            if (!exists) {
                System.out.println("→ Synchronisation de l'utilisateur...");
                synchroniserUtilisateur(oidcUser);
            } else {
                System.out.println("→ Utilisateur déjà existant, pas de synchronisation");
            }
        } else {
            System.out.println("ERREUR: Principal n'est pas OidcUser !");
        }

        // Continuer avec le comportement par défaut (redirection vers
        // defaultSuccessUrl)
        System.out.println("=== Redirection vers defaultSuccessUrl ===");
        super.onAuthenticationSuccess(request, response, authentication);
    }

    private void synchroniserUtilisateur(OidcUser oidcUser) {
        String email = oidcUser.getEmail();
        String nom = oidcUser.getFamilyName();
        String prenom = oidcUser.getGivenName();

        // Par défaut, on attribue le rôle CANDIDAT (et on le crée s'il n'existe pas)
        Role roleCandidat = roleRepository.findByNomRole(NomRole.CANDIDAT)
                .orElseGet(() -> {
                    System.out.println("⚠️ OAuth2Handler: Rôle CANDIDAT introuvable -> Création automatique...");
                    Role nouveauRole = new Role(null, NomRole.CANDIDAT);
                    return roleRepository.save(nouveauRole);
                });

        Utilisateur nouvelUtilisateur = Utilisateur.builder()
                .keycloakUserId(oidcUser.getSubject())
                .email(email != null ? email : "inconnu@esmt.sn")
                .nom(nom != null ? nom : "Inconnu")
                .prenom(prenom != null ? prenom : "")
                .dateCreation(new Date())
                .role(roleCandidat)
                .build();

        utilisateurRepository.save(nouvelUtilisateur);
        System.out.println(">>> SYNCHRO OAUTH2 : Utilisateur créé localement : " + email);
    }
}
