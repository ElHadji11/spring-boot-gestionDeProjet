package com.esmt.m2isi.backendrecherche.controllers;

import com.esmt.m2isi.backendrecherche.entities.Utilisateur;
import com.esmt.m2isi.backendrecherche.repositories.UtilisateurRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.core.oidc.user.OidcUser;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/profile")
@RequiredArgsConstructor
public class ProfileController {

    private final UtilisateurRepository utilisateurRepository;

    @GetMapping
    public String showProfile(@AuthenticationPrincipal OidcUser principal, Model model) {
        String keycloakUserId = principal.getSubject();
        Utilisateur user = utilisateurRepository.findByKeycloakUserId(keycloakUserId)
                .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé"));

        model.addAttribute("user", user);
        return "profile/form";
    }

    @PostMapping
    public String updateProfile(@AuthenticationPrincipal OidcUser principal, @ModelAttribute Utilisateur updatedUser,
            Model model) {
        String keycloakUserId = principal.getSubject();
        Utilisateur existingUser = utilisateurRepository.findByKeycloakUserId(keycloakUserId)
                .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé"));

        // Mise à jour des champs modifiables
        existingUser.setNom(updatedUser.getNom());
        existingUser.setPrenom(updatedUser.getPrenom());
        existingUser.setEmail(updatedUser.getEmail());
        existingUser.setInstitution(updatedUser.getInstitution());

        utilisateurRepository.save(existingUser);

        return "redirect:/profile?success=true";
    }
}
