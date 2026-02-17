package com.esmt.m2isi.backendrecherche.controllers;

import com.esmt.m2isi.backendrecherche.entities.Projet;
import com.esmt.m2isi.backendrecherche.entities.Utilisateur;
import com.esmt.m2isi.backendrecherche.entities.NomRole;
import com.esmt.m2isi.backendrecherche.entities.Role;
import com.esmt.m2isi.backendrecherche.repositories.ProjetRepository;
import com.esmt.m2isi.backendrecherche.repositories.UtilisateurRepository;
import com.esmt.m2isi.backendrecherche.repositories.RoleRepository;
import com.esmt.m2isi.backendrecherche.services.ProjetService;

import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.core.oidc.user.OidcUser;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.List;

@Controller
@RequiredArgsConstructor
public class WebController {

    private final ProjetService projetService;
    private final UtilisateurRepository utilisateurRepository;
    private final ProjetRepository projetRepository;
    private final RoleRepository roleRepository;

    // ============================================
    // PAGES PUBLIQUES
    // ============================================

    @GetMapping("/")
    public String home() {
        return "index";
    }

    @GetMapping("/index")
    public String index() {
        return "index";
    }

    /**
     * Cette page affiche votre JSP login.jsp
     */
    @GetMapping("/login")
    public String login() {
        return "login"; // Retourne /WEB-INF/jsp/login.jsp
    }

    /**
     * Endpoint de test pour vérifier que le serveur fonctionne
     */
    @ResponseBody
    @GetMapping("/test-alive")
    public String testAlive() {
        return "<h1>Le serveur est VIVANT ! 🚀</h1>";
    }

    // Mappings /liste, /projets, /projets/detail removed to avoid conflict with
    // ProjetViewController
    // Sync logic migrated to ProjetViewController
}