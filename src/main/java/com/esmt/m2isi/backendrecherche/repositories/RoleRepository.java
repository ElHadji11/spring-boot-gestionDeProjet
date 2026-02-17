package com.esmt.m2isi.backendrecherche.repositories;

import com.esmt.m2isi.backendrecherche.entities.NomRole;
import com.esmt.m2isi.backendrecherche.entities.Role;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;


public interface RoleRepository extends JpaRepository<Role, Long> {
    Optional<Role> findByNomRole(NomRole nomRole);}
