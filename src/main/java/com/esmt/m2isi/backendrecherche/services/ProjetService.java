package com.esmt.m2isi.backendrecherche.services;

import com.esmt.m2isi.backendrecherche.entities.Projet;
import com.esmt.m2isi.backendrecherche.entities.StatutProjet;
import com.esmt.m2isi.backendrecherche.entities.Utilisateur;
import com.esmt.m2isi.backendrecherche.repositories.ProjetRepository;
import com.esmt.m2isi.backendrecherche.repositories.UtilisateurRepository;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ProjetService {
    private final ProjetRepository projetRepository;
    private final UtilisateurRepository utilisateurRepository; // Pour récupérer l'auteur

    @Transactional
    public Projet declarerProjet(Projet projet, String clerkUserId) {
        // 1. On récupère l'utilisateur connecté via son ID Clerk
        Utilisateur responsable = utilisateurRepository.findByKeycloakUserId(clerkUserId)
                .orElseThrow(() -> new RuntimeException("Utilisateur introuvable"));

        // 2. "Association automatique au profil du candidat" [cite: 128]
        projet.setResponsable(responsable);

        // 3. Règles par défaut
        if (projet.getNiveauAvancement() == null)
            projet.setNiveauAvancement(0);
        if (projet.getStatutProjet() == null)
            projet.setStatutProjet(StatutProjet.EN_COURS);

        return projetRepository.save(projet);
    }

    public List<Projet> listerProjets(String keycloakUserId, boolean isPrivileged) {
        if (isPrivileged) {
            return projetRepository.findAll(); // Gestionnaire/Admin voit tout
        } else {
            return projetRepository.findAllByUtilisateurId(keycloakUserId); // Candidat voit uniquement les siens
        }
    }

    @Transactional
    public Projet modifierProjet(Long projetId, Projet projetModifie) {
        Projet projetExistant = projetRepository.findById(projetId)
                .orElseThrow(() -> new RuntimeException("Projet introuvable"));

        // Mise à jour des champs éditables [cite: 121]
        projetExistant.setTitreProjet(projetModifie.getTitreProjet());
        projetExistant.setDescription(projetModifie.getDescription());
        projetExistant.setBudgetEstime(projetModifie.getBudgetEstime());
        projetExistant.setNiveauAvancement(projetModifie.getNiveauAvancement());
        projetExistant.setStatutProjet(projetModifie.getStatutProjet());
        projetExistant.setDateDebut(projetModifie.getDateDebut());
        projetExistant.setDateFin(projetModifie.getDateFin());
        projetExistant.setInstitution(projetModifie.getInstitution());
        // On ne change pas le responsable ici par sécurité

        if (projetModifie.getDomaine() != null) {
            projetExistant.setDomaine(projetModifie.getDomaine());
        }

        if (projetModifie.getParticipants() != null) {
            projetExistant.setParticipants(projetModifie.getParticipants());
        }

        return projetRepository.save(projetExistant);

    }

    @Transactional
    public void supprimerProjet(Long id) {
        if (!projetRepository.existsById(id)) {
            throw new RuntimeException("Impossible de supprimer : Projet introuvable");
        }
        projetRepository.deleteById(id);
    }

    public Projet trouverProjetParId(Long id) {
        return projetRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Projet introuvable avec l'ID : " + id));
    }

    public List<Projet> listerParStatut(StatutProjet statut) {
        return projetRepository.findByStatutProjet(statut);
    }

    public long compterProjets() {
        return projetRepository.count();
    }

    @Transactional
    public Projet ajouterParticipant(Long projetId, String emailParticipant) {
        Projet projet = projetRepository.findById(projetId)
                .orElseThrow(() -> new RuntimeException("Projet introuvable"));

        Utilisateur participant = utilisateurRepository.findByEmail(emailParticipant)
                .orElseThrow(() -> new RuntimeException("Aucun utilisateur avec l'email : " + emailParticipant));

        // Vérification pour ne pas ajouter deux fois la même personne
        if (!projet.getParticipants().contains(participant)) {
            projet.getParticipants().add(participant);
        }

        return projetRepository.save(projet);
    }

    @Transactional
    public Projet ajouterParticipant(Long projetId, Long userId) {
        Projet projet = projetRepository.findById(projetId)
                .orElseThrow(() -> new RuntimeException("Projet introuvable"));

        Utilisateur participant = utilisateurRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("Utilisateur introuvable"));

        if (!projet.getParticipants().contains(participant)) {
            projet.getParticipants().add(participant);
        }

        return projetRepository.save(projet);
    }

    @Transactional
    public Projet retirerParticipant(Long projetId, Long userId) {
        Projet projet = projetRepository.findById(projetId)
                .orElseThrow(() -> new RuntimeException("Projet introuvable"));

        Utilisateur participant = utilisateurRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("Utilisateur introuvable"));

        projet.getParticipants().remove(participant);

        return projetRepository.save(projet);
    }

    @Transactional
    public void changerStatut(Long projetId, StatutProjet nouveauStatut) {
        Projet projet = projetRepository.findById(projetId)
                .orElseThrow(() -> new RuntimeException("Projet introuvable"));
        projet.setStatutProjet(nouveauStatut);
        projetRepository.save(projet);
    }
}
