package com.esmt.m2isi.backendrecherche.controllers;

import com.esmt.m2isi.backendrecherche.entities.NomRole;
import com.esmt.m2isi.backendrecherche.entities.Role;
import com.esmt.m2isi.backendrecherche.entities.Utilisateur;
import com.esmt.m2isi.backendrecherche.repositories.ProjetRepository;
import com.esmt.m2isi.backendrecherche.repositories.RoleRepository;
import com.esmt.m2isi.backendrecherche.repositories.UtilisateurRepository;
import lombok.RequiredArgsConstructor;

import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.core.oidc.user.OidcUser;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.Date;
import java.util.List;
import java.util.Map;

@Controller
@RequiredArgsConstructor
public class DashboardController {

        private final ProjetRepository projetRepository;
        private final UtilisateurRepository utilisateurRepository;
        private final RoleRepository roleRepository;

        @GetMapping("/dashboard")
        @PreAuthorize("isAuthenticated()")
        public String dashboard(@AuthenticationPrincipal OidcUser principal, Model model) {
                // 1. Vérification / Synchronisation de l'utilisateur (comme dans
                // ProjetViewController)
                Utilisateur user = utilisateurRepository.findByKeycloakUserId(principal.getSubject())
                                .orElseGet(() -> {
                                        Role roleCandidat = roleRepository.findByNomRole(NomRole.CANDIDAT)
                                                        .orElseGet(() -> roleRepository
                                                                        .save(new Role(null, NomRole.CANDIDAT)));

                                        Utilisateur nouveau = Utilisateur.builder()
                                                        .keycloakUserId(principal.getSubject())
                                                        .email(principal.getEmail() != null ? principal.getEmail()
                                                                        : "inconnu@esmt.sn")
                                                        .nom(principal.getFamilyName() != null
                                                                        ? principal.getFamilyName()
                                                                        : "Inconnu")
                                                        .prenom(principal.getGivenName() != null
                                                                        ? principal.getGivenName()
                                                                        : "")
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
                boolean isPrivileged = user.getRole().getNomRole() == NomRole.ADMIN
                                || user.getRole().getNomRole() == NomRole.GESTIONNAIRE;
                String userId = user.getKeycloakUserId();

                // 2. Récupération des statistiques conditionnelle
                long nombreProjets;
                Double moyenneAvancement;
                List<Object[]> projetsParDomaine;
                List<Object[]> projetsParStatut;
                List<Object[]> budgetParDomaine;
                List<Object[]> projetsParParticipant;
                List<Object[]> evolutionTemporelle;
                List<Object[]> avancementParDomaine;

                if (isPrivileged) {
                        nombreProjets = projetRepository.count();
                        moyenneAvancement = projetRepository.getMoyenneAvancement();
                        projetsParDomaine = projetRepository.countProjetsParDomaine();
                        projetsParStatut = projetRepository.countProjetsParStatut();
                        budgetParDomaine = projetRepository.sumBudgetParDomaine();
                        projetsParParticipant = projetRepository.countProjetsParParticipant();
                        evolutionTemporelle = projetRepository.countProjetsParAnnee();
                        avancementParDomaine = projetRepository.avgAvancementParDomaine();
                } else {
                        // Stats pour le candidat (ses projets uniquement)
                        nombreProjets = projetRepository.countByUtilisateurId(userId);
                        moyenneAvancement = projetRepository.getMoyenneAvancementByUtilisateurId(userId);
                        projetsParDomaine = projetRepository.countProjetsParDomaineByUtilisateurId(userId);
                        projetsParStatut = projetRepository.countProjetsParStatutByUtilisateurId(userId);
                        budgetParDomaine = projetRepository.sumBudgetParDomaineByUtilisateurId(userId);
                        projetsParParticipant = projetRepository.countProjetsParParticipantByUtilisateurId(userId);
                        evolutionTemporelle = projetRepository.countProjetsParAnneeByUtilisateurId(userId);
                        avancementParDomaine = projetRepository.avgAvancementParDomaineByUtilisateurId(userId);
                }

                // 3. Passage au modèle
                model.addAttribute("nombreProjets", nombreProjets);
                model.addAttribute("moyenneAvancement",
                                moyenneAvancement != null ? Math.round(moyenneAvancement * 100.0) / 100.0 : 0);

                // Données pour les graphiques
                model.addAttribute("statsDomaine", projetsParDomaine);
                model.addAttribute("statsStatut", projetsParStatut);
                model.addAttribute("statsEvolution", evolutionTemporelle);
                model.addAttribute("statsParticipants", projetsParParticipant);
                model.addAttribute("statsBudget", budgetParDomaine);
                model.addAttribute("statsAvancementDomaine", avancementParDomaine);

                model.addAttribute("nomUser", (user.getPrenom() != null ? user.getPrenom() : "") + " "
                                + (user.getNom() != null ? user.getNom() : ""));
                model.addAttribute("userRole", user.getRole().getNomRole());

                return "dashboard"; // View name
        }

        // Endpoint temporaire pour tester (Promotion en ADMIN)
        @GetMapping("/dashboard/promote")
        @PreAuthorize("isAuthenticated()")
        public String promoteToAdmin(@AuthenticationPrincipal OidcUser principal) {
                Utilisateur user = utilisateurRepository.findByKeycloakUserId(principal.getSubject()).orElseThrow();
                Role roleAdmin = roleRepository.findByNomRole(NomRole.ADMIN)
                                .orElseGet(() -> roleRepository.save(new Role(null, NomRole.ADMIN)));

                user.setRole(roleAdmin);
                utilisateurRepository.save(user);

                return "redirect:/dashboard";
        }
}
