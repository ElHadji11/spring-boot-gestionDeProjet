package com.esmt.m2isi.backendrecherche.controllers;

import com.esmt.m2isi.backendrecherche.entities.NomRole;
import com.esmt.m2isi.backendrecherche.entities.Projet;
import com.esmt.m2isi.backendrecherche.entities.StatutProjet;
import com.esmt.m2isi.backendrecherche.entities.Utilisateur;
import com.esmt.m2isi.backendrecherche.repositories.UtilisateurRepository;
import com.esmt.m2isi.backendrecherche.repositories.RoleRepository;
import com.esmt.m2isi.backendrecherche.repositories.DomaineRechercheRepository;
import com.esmt.m2isi.backendrecherche.entities.Role;
import java.util.Date;
import java.util.List;
import java.util.Map;
import com.esmt.m2isi.backendrecherche.services.ProjetService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.core.oidc.user.OidcUser;
import org.springframework.stereotype.Controller;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
// @RequestMapping("/projets") // Removed class level mapping to avoid issues
@RequiredArgsConstructor
public class ProjetViewController {

    private final ProjetService projetService;
    private final UtilisateurRepository utilisateurRepository;
    private final RoleRepository roleRepository;
    private final DomaineRechercheRepository domaineRechercheRepository;

    @ModelAttribute
    public void addAttributes(@AuthenticationPrincipal OidcUser principal, Model model) {
        if (principal != null) {
            String keycloakUserId = principal.getSubject();

            // Vérification ou Création de l'utilisateur (Synchronisation)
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

            // Synchronisation du rôle depuis Keycloak
            Map<String, Object> realmAccess = principal.getClaim("realm_access");
            if (realmAccess != null && realmAccess.containsKey("roles")) {
                List<String> roles = (List<String>) realmAccess.get("roles");
                NomRole newRole = null;

                if (roles.contains("ADMIN")) {
                    newRole = NomRole.ADMIN;
                } else if (roles.contains("GESTIONNAIRE")) {
                    newRole = NomRole.GESTIONNAIRE;
                }

                if (newRole != null && user.getRole().getNomRole() != newRole) {
                    NomRole finalNewRole = newRole;
                    Role roleObj = roleRepository.findByNomRole(newRole)
                            .orElseGet(() -> roleRepository.save(new Role(null, finalNewRole)));
                    user.setRole(roleObj);
                    user = utilisateurRepository.save(user);
                }
            }

            String nomComplet = (user.getPrenom() != null ? user.getPrenom() : "") + " " +
                    (user.getNom() != null ? user.getNom() : "");
            if (nomComplet.trim().isEmpty())
                nomComplet = user.getEmail();

            model.addAttribute("nomUser", nomComplet);
            model.addAttribute("userRole", user.getRole().getNomRole().name());

            boolean isAdmin = user.getRole().getNomRole() == NomRole.ADMIN;
            boolean isManager = user.getRole().getNomRole() == NomRole.GESTIONNAIRE;
            boolean isCandidate = user.getRole().getNomRole() == NomRole.CANDIDAT;
            boolean isPrivileged = isAdmin || isManager;

            model.addAttribute("isAdmin", isAdmin);
            model.addAttribute("isManager", isManager);
            model.addAttribute("isCandidate", isCandidate);
            model.addAttribute("isPrivileged", isPrivileged);
            model.addAttribute("currentUserId", keycloakUserId);
        }
    }

    @GetMapping("/projets")
    @PreAuthorize("isAuthenticated()")
    public String lister(@AuthenticationPrincipal OidcUser principal, Model model) {
        String keycloakUserId = principal.getSubject();
        Utilisateur user = utilisateurRepository.findByKeycloakUserId(keycloakUserId).orElseThrow();
        boolean isPrivileged = user.getRole().getNomRole() == NomRole.GESTIONNAIRE ||
                user.getRole().getNomRole() == NomRole.ADMIN;

        model.addAttribute("projets", projetService.listerProjets(keycloakUserId, isPrivileged));
        return "projets/liste";
    }

    @GetMapping("/projets/nouveau")
    @PreAuthorize("isAuthenticated()")
    public String nouveau(Model model) {
        model.addAttribute("projet", new Projet());
        model.addAttribute("domaines", domaineRechercheRepository.findAll());
        model.addAttribute("titrePage", "Nouveau Projet");
        return "projets/form";
    }

    @PostMapping("/projets")
    @PreAuthorize("isAuthenticated()")
    public String enregistrer(@ModelAttribute Projet projet, @AuthenticationPrincipal OidcUser principal) {
        projetService.declarerProjet(projet, principal.getSubject());
        return "redirect:/projets";
    }

    @GetMapping("/projets/{id}")
    @PreAuthorize("isAuthenticated()")
    public String detail(@PathVariable Long id, Model model) {
        try {
            model.addAttribute("projet", projetService.trouverProjetParId(id));
            return "projets/detail";
        } catch (RuntimeException e) {
            return "redirect:/projets";
        }
    }

    @GetMapping("/projets/{id}/edit")
    @PreAuthorize("isAuthenticated()")
    public String editer(@PathVariable Long id, Model model, @AuthenticationPrincipal OidcUser principal) {
        Utilisateur user = utilisateurRepository.findByKeycloakUserId(principal.getSubject()).orElseThrow();
        Projet projet = projetService.trouverProjetParId(id);

        boolean isOwner = projet.getResponsable().getKeycloakUserId().equals(principal.getSubject());
        boolean isPrivileged = user.getRole().getNomRole() == NomRole.GESTIONNAIRE ||
                user.getRole().getNomRole() == NomRole.ADMIN;

        // SEUL le propriétaire peut modifier sa soumission s'il n'est pas encore validé
        // ?
        // Ou l'admin/gestionnaire peut aussi ?
        // Restons sur la logique précédente : Owner ou Privileged.
        if (!isOwner && !isPrivileged) {
            throw new AccessDeniedException("Vous n'avez pas les droits pour modifier ce projet.");
        }

        try {
            model.addAttribute("projet", projet);
            model.addAttribute("domaines", domaineRechercheRepository.findAll());
            model.addAttribute("titrePage", "Modifier le Projet");
            model.addAttribute("statuts", StatutProjet.values());
            model.addAttribute("allUsers", utilisateurRepository.findAllByRoleNomRole(NomRole.CANDIDAT));
            return "projets/form";
        } catch (RuntimeException e) {
            return "redirect:/projets";
        }
    }

    @PostMapping("/projets/{id}")
    @PreAuthorize("isAuthenticated()")
    public String mettreAJour(@PathVariable Long id, @ModelAttribute Projet projet,
            @AuthenticationPrincipal OidcUser principal) {
        Utilisateur user = utilisateurRepository.findByKeycloakUserId(principal.getSubject()).orElseThrow();
        Projet projetExistant = projetService.trouverProjetParId(id);

        boolean isOwner = projetExistant.getResponsable().getKeycloakUserId().equals(principal.getSubject());
        boolean isPrivileged = user.getRole().getNomRole() == NomRole.GESTIONNAIRE ||
                user.getRole().getNomRole() == NomRole.ADMIN;

        if (!isOwner && !isPrivileged) {
            throw new AccessDeniedException("Vous n'avez pas les droits pour modifier ce projet.");
        }
        projetService.modifierProjet(id, projet);
        return "redirect:/projets";
    }

    @PostMapping("/projets/{id}/delete")
    @PreAuthorize("isAuthenticated()")
    public String supprimer(@PathVariable Long id, @AuthenticationPrincipal OidcUser principal) {
        Utilisateur user = utilisateurRepository.findByKeycloakUserId(principal.getSubject()).orElseThrow();
        if (user.getRole().getNomRole() != NomRole.ADMIN) {
            throw new AccessDeniedException("Vous n'avez pas les droits pour supprimer ce projet.");
        }
        projetService.supprimerProjet(id);
        return "redirect:/projets";
    }

    @ModelAttribute("allUsers")
    public List<Utilisateur> getAllUsers() {
        return utilisateurRepository.findAllByRoleNomRole(NomRole.CANDIDAT);
    }

    @PostMapping("/projets/{id}/participants")
    @PreAuthorize("hasAnyAuthority('GESTIONNAIRE', 'ADMIN')")
    public String ajouterParticipant(@PathVariable Long id, @RequestParam Long userId) {
        projetService.ajouterParticipant(id, userId);
        return "redirect:/projets/" + id;
    }

    @PostMapping("/projets/{id}/participants/delete")
    @PreAuthorize("hasAnyAuthority('GESTIONNAIRE', 'ADMIN')")
    public String retirerParticipant(@PathVariable Long id, @RequestParam Long userId) {
        projetService.retirerParticipant(id, userId);
        return "redirect:/projets/" + id;
    }
}
