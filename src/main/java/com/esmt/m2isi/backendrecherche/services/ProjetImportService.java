package com.esmt.m2isi.backendrecherche.services;


import com.esmt.m2isi.backendrecherche.entities.DomaineRecherche;
import com.esmt.m2isi.backendrecherche.entities.Projet;
import com.esmt.m2isi.backendrecherche.entities.StatutProjet;
import com.esmt.m2isi.backendrecherche.entities.Utilisateur;
import com.esmt.m2isi.backendrecherche.repositories.DomaineRechercheRepository;
import com.esmt.m2isi.backendrecherche.repositories.ProjetRepository;
import com.esmt.m2isi.backendrecherche.repositories.UtilisateurRepository;

import com.opencsv.CSVParserBuilder;
import com.opencsv.CSVReader;
import com.opencsv.CSVReaderBuilder;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.InputStreamReader;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class ProjetImportService {
    private final ProjetRepository projetRepository;
    private final DomaineRechercheRepository domaineRepository;
    private final UtilisateurRepository utilisateurRepository; // Supposons qu'on a ajouté findByEmail

    @Transactional
    public List<Projet> importerProjets(MultipartFile file) {
        List<Projet> projetsImportes = new ArrayList<>();

        try (CSVReader reader = new CSVReaderBuilder(new InputStreamReader(file.getInputStream()))
                .withCSVParser(new CSVParserBuilder().withSeparator(';').build()) // Séparateur ;
                .withSkipLines(1) // On saute l'en-tête
                .build()) {

            List<String[]> lignes = reader.readAll();

            for (String[] colonne : lignes) {
                // Mapping des colonnes (Attention à l'ordre du CSV !)
                // 0:titre, 1:desc, 2:budget, 3:date_debut, 4:date_fin, 5:domaine, 6:email

                String titre = colonne[0];
                String description = colonne[1];
                Double budget = Double.parseDouble(colonne[2]);
                LocalDate dateDebut = LocalDate.parse(colonne[3]); // Format YYYY-MM-DD
                LocalDate dateFin = LocalDate.parse(colonne[4]);
                String nomDomaine = colonne[5];
                String emailResponsable = colonne[6];

                // 1. Gestion du Domaine (On le cherche, s'il n'existe pas, on le crée ?)
                // Pour l'exercice, disons qu'il doit exister.
                DomaineRecherche domaine = domaineRepository.findByNom(nomDomaine)
                        .orElseThrow(() -> new RuntimeException("Domaine inconnu : " + nomDomaine));

                // 2. Gestion du Responsable
                // On cherche l'utilisateur par son email (il faut ajouter cette méthode dans le repo)
                // Si pas trouvé, on ne peut pas importer le projet
                Utilisateur responsable = utilisateurRepository.findByEmail(emailResponsable)
                        .orElseThrow(() -> new RuntimeException("Utilisateur inconnu : " + emailResponsable));

                // 3. Création de l'objet Projet
                Projet projet = Projet.builder()
                        .titreProjet(titre)
                        .description(description)
                        .budgetEstime(budget)
                        .dateDebut(dateDebut)
                        .dateFin(dateFin)
                        .domaine(domaine)
                        .responsable(responsable)
                        .statutProjet(StatutProjet.EN_COURS) // Par défaut
                        .niveauAvancement(0)
                        .build();

                projetsImportes.add(projet);
            }

            // Sauvegarde en masse
            return projetRepository.saveAll(projetsImportes);

        } catch (Exception e) {
            throw new RuntimeException("Erreur lors de l'import CSV : " + e.getMessage());
        }
    }
}
