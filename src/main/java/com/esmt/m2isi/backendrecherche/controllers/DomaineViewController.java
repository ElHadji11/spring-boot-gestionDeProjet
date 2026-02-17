package com.esmt.m2isi.backendrecherche.controllers;

import com.esmt.m2isi.backendrecherche.entities.DomaineRecherche;
import com.esmt.m2isi.backendrecherche.entities.NomRole;
import com.esmt.m2isi.backendrecherche.entities.Role;
import com.esmt.m2isi.backendrecherche.entities.Utilisateur;
import com.esmt.m2isi.backendrecherche.repositories.RoleRepository;
import com.esmt.m2isi.backendrecherche.repositories.UtilisateurRepository;
import com.esmt.m2isi.backendrecherche.services.DomaineRechercheService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.core.oidc.user.OidcUser;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.Date;

@Controller
@RequestMapping("/domaines")
@RequiredArgsConstructor
public class DomaineViewController {

    private final DomaineRechercheService domaineRechercheService;
    private final UtilisateurRepository utilisateurRepository;
    private final RoleRepository roleRepository;

    @ModelAttribute
    public void addAttributes(@AuthenticationPrincipal OidcUser principal, Model model) {
        if (principal != null) {
            String keycloakUserId = principal.getSubject();

            // Synchronisation Utilisateur (comme dans ProjetViewController)
            Utilisateur user = utilisateurRepository.findByKeycloakUserId(keycloakUserId)
                    .orElseGet(() -> {
                        Role roleCandidat = roleRepository.findByNomRole(NomRole.CANDIDAT)
                                .orElseGet(() -> roleRepository.save(new Role(null, NomRole.CANDIDAT)));

                        Utilisateur nouveau = Utilisateur.builder()
                                .keycloakUserId(keycloakUserId)
                                .email(principal.getEmail() != null ? principal.getEmail() : "inconnu@esmt.sn")
                                .nom(principal.getFamilyName() != null ? principal.getFamilyName() : "Inconnu")
                                .prenom(principal.getGivenName() != null ? principal.getGivenName() : "")
                                .dateCreation(new Date())
                                .role(roleCandidat)
                                .build();

                        return utilisateurRepository.save(nouveau);
                    });

            String nomComplet = (user.getPrenom() != null ? user.getPrenom() : "") + " " +
                    (user.getNom() != null ? user.getNom() : "");
            if (nomComplet.trim().isEmpty())
                nomComplet = user.getEmail();

            model.addAttribute("nomUser", nomComplet);
            model.addAttribute("userRole", user.getRole().getNomRole().name());

            boolean isPrivileged = user.getRole().getNomRole() == NomRole.GESTIONNAIRE ||
                    user.getRole().getNomRole() == NomRole.ADMIN;
            model.addAttribute("isPrivileged", isPrivileged);
        }
    }

    @GetMapping
    @PreAuthorize("isAuthenticated()")
    public String lister(Model model) {
        model.addAttribute("domaines", domaineRechercheService.listerDomaines());
        return "domaines/liste";
    }

    @GetMapping("/{id:[0-9]+}")
    @PreAuthorize("isAuthenticated()")
    public String detail(@PathVariable Long id, Model model) {
        model.addAttribute("domaine", domaineRechercheService.trouverParId(id));
        return "domaines/detail";
    }

    @GetMapping("/form")
    @PreAuthorize("isAuthenticated()")
    public String formRedirect() {
        return "redirect:/domaines/nouveau";
    }

    @GetMapping("/nouveau")
    @PreAuthorize("isAuthenticated()")
    public String nouveau(Model model, @AuthenticationPrincipal OidcUser principal) {
        // verifierDroits(principal); // Autorisé pour tous
        model.addAttribute("domaine", new DomaineRecherche());
        model.addAttribute("titrePage", "Nouveau Domaine");
        return "domaines/form";
    }

    @PostMapping
    @PreAuthorize("isAuthenticated()")
    public String creer(@ModelAttribute("domaine") DomaineRecherche domaine,
            org.springframework.validation.BindingResult bindingResult, Model model,
            @AuthenticationPrincipal OidcUser principal) {
        // verifierDroits(principal); // Autorisé pour tous
        try {
            domaineRechercheService.creerDomaine(domaine);
        } catch (IllegalArgumentException e) {
            bindingResult.rejectValue("nom", "error.domaine", e.getMessage());
            model.addAttribute("titrePage", "Nouveau Domaine");
            return "domaines/form";
        }
        return "redirect:/domaines";
    }

    @GetMapping("/{id:[0-9]+}/edit")
    @PreAuthorize("isAuthenticated()")
    public String editer(@PathVariable Long id, Model model, @AuthenticationPrincipal OidcUser principal) {
        verifierDroits(principal);
        model.addAttribute("domaine", domaineRechercheService.trouverParId(id));
        model.addAttribute("titrePage", "Modifier le Domaine");
        return "domaines/form";
    }

    @PostMapping("/{id:[0-9]+}")
    @PreAuthorize("isAuthenticated()")
    public String mettreAJour(@PathVariable Long id, @ModelAttribute("domaine") DomaineRecherche domaine,
            org.springframework.validation.BindingResult bindingResult, Model model,
            @AuthenticationPrincipal OidcUser principal) {
        verifierDroits(principal);
        try {
            domaineRechercheService.modifierDomaine(id, domaine);
        } catch (IllegalArgumentException e) {
            bindingResult.rejectValue("nom", "error.domaine", e.getMessage());
            model.addAttribute("titrePage", "Modifier le Domaine");
            return "domaines/form";
        }
        return "redirect:/domaines";
    }

    @PostMapping("/{id:[0-9]+}/delete")
    @PreAuthorize("isAuthenticated()")
    public String supprimer(@PathVariable Long id, @AuthenticationPrincipal OidcUser principal) {
        verifierDroits(principal);
        domaineRechercheService.supprimerDomaine(id);
        return "redirect:/domaines";
    }

    private void verifierDroits(OidcUser principal) {
        Utilisateur user = utilisateurRepository.findByKeycloakUserId(principal.getSubject()).orElseThrow();
        if (user.getRole().getNomRole() != NomRole.GESTIONNAIRE && user.getRole().getNomRole() != NomRole.ADMIN) {
            throw new AccessDeniedException("Accès refusé : Droits insuffisants.");
        }
    }
}
