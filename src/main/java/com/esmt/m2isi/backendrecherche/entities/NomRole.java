package com.esmt.m2isi.backendrecherche.entities;


public enum NomRole {
    CANDIDAT,
    GESTIONNAIRE,
    ADMIN;

    public boolean isPrivileged() {
        return this == GESTIONNAIRE || this == ADMIN;
    }

}
