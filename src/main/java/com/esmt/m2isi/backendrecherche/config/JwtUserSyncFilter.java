package com.esmt.m2isi.backendrecherche.config;

import com.esmt.m2isi.backendrecherche.entities.NomRole;
import com.esmt.m2isi.backendrecherche.entities.Role;
import com.esmt.m2isi.backendrecherche.entities.Utilisateur;
import com.esmt.m2isi.backendrecherche.repositories.RoleRepository;
import com.esmt.m2isi.backendrecherche.repositories.UtilisateurRepository;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.lang.NonNull;
import org.springframework.security.authentication.AnonymousAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.util.Date;
import java.util.Map;

@Component
@RequiredArgsConstructor
public class JwtUserSyncFilter extends OncePerRequestFilter {

    private final UtilisateurRepository utilisateurRepository;
    private final RoleRepository roleRepository;

    @Override
    protected void doFilterInternal(@NonNull HttpServletRequest request,
            @NonNull HttpServletResponse response,
            @NonNull FilterChain filterChain) throws ServletException, IOException {

        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();

        // On synchronise à chaque requête authentifiée pour être sûr que les rôles sont
        // à jour
        if (authentication != null && !(authentication instanceof AnonymousAuthenticationToken)
                && authentication.getPrincipal() instanceof Jwt jwt) {
            synchroniserUtilisateur(jwt);
        }

        filterChain.doFilter(request, response);
    }

    private void synchroniserUtilisateur(Jwt jwt) {
        String keycloakUserId = jwt.getSubject();
        String email = jwt.getClaimAsString("email");
        String nom = jwt.getClaimAsString("family_name");
        String prenom = jwt.getClaimAsString("given_name");

        Utilisateur user = utilisateurRepository.findByKeycloakUserId(keycloakUserId)
                .orElseGet(() -> Utilisateur.builder()
                        .keycloakUserId(keycloakUserId)
                        .dateCreation(new Date())
                        .build());

        user.setEmail(email != null ? email : "inconnu@esmt.sn");
        user.setNom(nom != null ? nom : "Inconnu");
        user.setPrenom(prenom != null ? prenom : "");

        // --- Synchronisation du Rôle ---
        Map<String, Object> realmAccess = jwt.getClaim("realm_access");
        NomRole roleDetermine = NomRole.CANDIDAT; // Rôle par défaut

        if (realmAccess != null && realmAccess.containsKey("roles")) {
            @SuppressWarnings("unchecked")
            java.util.List<String> roles = (java.util.List<String>) realmAccess.get("roles");

            // Vérification insensible à la casse
            boolean isAdmin = roles.stream().anyMatch(r -> r.equalsIgnoreCase("ADMIN"));
            boolean isManager = roles.stream().anyMatch(r -> r.equalsIgnoreCase("GESTIONNAIRE"));

            if (isAdmin) {
                roleDetermine = NomRole.ADMIN;
            } else if (isManager) {
                roleDetermine = NomRole.GESTIONNAIRE;
            }
        }

        // Si le rôle a changé ou est nouveau
        if (user.getRole() == null || user.getRole().getNomRole() != roleDetermine) {
            NomRole finalRole = roleDetermine;
            Role roleObj = roleRepository.findByNomRole(finalRole)
                    .orElseGet(() -> roleRepository.save(new Role(null, finalRole)));
            user.setRole(roleObj);
            System.out.println(">>> SYNCHRO JWT : Rôle mis à jour pour " + email + " -> " + finalRole);
        }

        utilisateurRepository.save(user);
    }
}