package com.esmt.m2isi.backendrecherche.repositories;

import com.esmt.m2isi.backendrecherche.entities.DomaineRecherche;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface DomaineRechercheRepository extends JpaRepository<DomaineRecherche, Long> {
    Optional<DomaineRecherche> findByNom(String nom);
}
