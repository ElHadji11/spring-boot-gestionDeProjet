package com.esmt.m2isi.backendrecherche.services;

import com.esmt.m2isi.backendrecherche.entities.DomaineRecherche;
import com.esmt.m2isi.backendrecherche.repositories.DomaineRechercheRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class DomaineRechercheService {

    private final DomaineRechercheRepository domaineRechercheRepository;

    public List<DomaineRecherche> listerDomaines() {
        return domaineRechercheRepository.findAll();
    }

    public DomaineRecherche trouverParId(Long id) {
        return domaineRechercheRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Domaine introuvable"));
    }

    @Transactional
    public DomaineRecherche creerDomaine(DomaineRecherche domaine) {
        if (domaineRechercheRepository.findByNom(domaine.getNom()).isPresent()) {
            throw new IllegalArgumentException("Un domaine avec ce nom existe déjà.");
        }
        return domaineRechercheRepository.save(domaine);
    }

    @Transactional
    public DomaineRecherche modifierDomaine(Long id, DomaineRecherche domaineModifie) {
        DomaineRecherche domaineExistant = trouverParId(id);

        // Check if new name exists and is not the current domain
        if (!domaineExistant.getNom().equals(domaineModifie.getNom()) &&
                domaineRechercheRepository.findByNom(domaineModifie.getNom()).isPresent()) {
            throw new IllegalArgumentException("Un domaine avec ce nom existe déjà.");
        }

        domaineExistant.setNom(domaineModifie.getNom());
        domaineExistant.setDescription(domaineModifie.getDescription());
        return domaineRechercheRepository.save(domaineExistant);
    }

    @Transactional
    public void supprimerDomaine(Long id) {
        if (!domaineRechercheRepository.existsById(id)) {
            throw new RuntimeException("Domaine introuvable");
        }
        domaineRechercheRepository.deleteById(id);
    }
}
