package com.esmt.m2isi.backendrecherche.controllers;

import com.esmt.m2isi.backendrecherche.entities.NomRole;
import com.esmt.m2isi.backendrecherche.entities.Role;
import com.esmt.m2isi.backendrecherche.entities.Utilisateur;
import com.esmt.m2isi.backendrecherche.repositories.RoleRepository;
import com.esmt.m2isi.backendrecherche.repositories.UtilisateurRepository;
import com.esmt.m2isi.backendrecherche.services.KeycloakService;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.client.OAuth2AuthorizedClient;
import org.springframework.security.oauth2.client.annotation.RegisteredOAuth2AuthorizedClient;
import org.springframework.security.oauth2.core.oidc.user.OidcUser;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/administrateur")
@RequiredArgsConstructor
@Slf4j
public class AdminController {

    private final UtilisateurRepository utilisateurRepository;
    private final RoleRepository roleRepository;
    private final KeycloakService keycloakService;

    @GetMapping("/users")
    // @PreAuthorize("hasAuthority('ADMIN')")
    public String users(@AuthenticationPrincipal OidcUser principal, Model model) {
        model.addAttribute("users", utilisateurRepository.findAll());
        model.addAttribute("roles", NomRole.values());
        if (principal != null) {
            model.addAttribute("currentUserId", principal.getSubject());
        }
        return "administrateur/users";
    }

    @PostMapping("/users/{id}/role")
    // @PreAuthorize("hasAuthority('ADMIN')")
    @Transactional
    public String updateRole(@PathVariable Long id, @RequestParam("role") String roleName,
            @AuthenticationPrincipal OidcUser principal,
            @RegisteredOAuth2AuthorizedClient("keycloak") OAuth2AuthorizedClient authorizedClient) {

        Utilisateur userToUpdate = utilisateurRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Utilisateur non trouvé"));

        if (principal != null && userToUpdate.getKeycloakUserId().equals(principal.getSubject())) {
            // Empêcher de changer son propre rôle par erreur
            return "redirect:/administrateur/users?error=self_update";
        }

        NomRole nomRole;
        try {
            nomRole = NomRole.valueOf(roleName);
        } catch (IllegalArgumentException e) {
            return "redirect:/administrateur/users?error=invalid_role";
        }

        // Use the logged-in user's token instead of separate admin credentials
        String token = authorizedClient.getAccessToken().getTokenValue();

        try {
            // Mettre à jour dans Keycloak en utilisant le token de l'utilisateur connecté
            keycloakService.updateUserRole(token, userToUpdate.getKeycloakUserId(), roleName);

            // 2. Mise à jour locale
            Role newRole = roleRepository.findByNomRole(nomRole)
                    .orElseGet(() -> roleRepository.save(new Role(null, nomRole)));

            userToUpdate.setRole(newRole);
            utilisateurRepository.save(userToUpdate);

        } catch (Exception e) {
            log.error("Erreur lors de la mise à jour du rôle", e);
            return "redirect:/administrateur/users?error=keycloak_error";
        }

        return "redirect:/administrateur/users?success=true";
    }
}
