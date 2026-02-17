package com.esmt.m2isi.backendrecherche.services;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Service;

import org.springframework.web.client.RestTemplate;
import java.util.*;
import lombok.extern.slf4j.Slf4j;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
@Slf4j
public class KeycloakService {

    @Value("${spring.security.oauth2.client.provider.keycloak.issuer-uri}")
    private String issuerUri;

    private final RestTemplate restTemplate = new RestTemplate();

    public void updateUserRole(String token, String userId, String roleName) {
        // String token = getAdminToken(); // Removed specific admin token retrieval
        String adminApiUrl = issuerUri.replace("/realms/esmt-realm", "/admin/realms/esmt-realm");

        HttpHeaders headers = new HttpHeaders();
        headers.setBearerAuth(token);
        headers.setContentType(MediaType.APPLICATION_JSON);

        // 1. Récupérer la représentation du nouveau rôle (REALM ROLE)
        String roleUrl = adminApiUrl + "/roles/" + roleName;
        HttpEntity<Void> request = new HttpEntity<>(headers);
        ResponseEntity<Map> roleResponse;
        try {
            roleResponse = restTemplate.exchange(roleUrl, HttpMethod.GET, request, Map.class);
        } catch (Exception e) {
            log.error("Rôle Keycloak introuvable: " + roleName, e);
            throw new RuntimeException("Rôle Keycloak introuvable: " + roleName);
        }
        Map<String, Object> newRoleRep = roleResponse.getBody();

        // 2. Récupérer les rôles actuels de l'utilisateur (realm roles)
        String userRolesUrl = adminApiUrl + "/users/" + userId + "/role-mappings/realm";
        ResponseEntity<List> userRolesResponse = restTemplate.exchange(userRolesUrl, HttpMethod.GET, request,
                List.class);
        List<Map<String, Object>> currentRoles = userRolesResponse.getBody();

        // 3. Identifier les rôles à supprimer (CANDIDAT, GESTIONNAIRE, ADMIN)
        List<Map<String, Object>> rolesToRemove = new ArrayList<>();
        if (currentRoles != null) {
            for (Object r : currentRoles) {
                Map<String, Object> roleMap = (Map<String, Object>) r;
                String name = (String) roleMap.get("name");
                if ((name.equals("CANDIDAT") || name.equals("GESTIONNAIRE") || name.equals("ADMIN"))
                        && !name.equals(roleName)) {
                    rolesToRemove.add(roleMap);
                }
            }
        }

        // 4. Supprimer les anciens rôles
        if (!rolesToRemove.isEmpty()) {
            HttpEntity<List<Map<String, Object>>> deleteRequest = new HttpEntity<>(rolesToRemove, headers);
            restTemplate.exchange(userRolesUrl, HttpMethod.DELETE, deleteRequest, Void.class);
        }

        // 5. Ajouter le nouveau rôle
        HttpEntity<List<Map<String, Object>>> addRequest = new HttpEntity<>(Collections.singletonList(newRoleRep),
                headers);
        restTemplate.exchange(userRolesUrl, HttpMethod.POST, addRequest, Void.class);

        log.info("Rôle Keycloak mis à jour pour user {}: {}", userId, roleName);
    }
}
