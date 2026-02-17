package com.esmt.m2isi.backendrecherche.config;

import java.util.Collection;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.annotation.Order;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.authority.mapping.GrantedAuthoritiesMapper;
import org.springframework.security.oauth2.client.registration.ClientRegistrationRepository;
import org.springframework.security.oauth2.client.oidc.web.logout.OidcClientInitiatedLogoutSuccessHandler;
import org.springframework.security.oauth2.core.oidc.user.OidcUserAuthority;
import org.springframework.security.oauth2.core.user.OAuth2UserAuthority;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.access.intercept.AuthorizationFilter;
import org.springframework.security.web.authentication.logout.LogoutSuccessHandler;

@Configuration
@EnableWebSecurity
@EnableMethodSecurity
public class SecurityConfig {

        /**
         * SÉCURITÉ POUR L'API REST (/api/**)
         * Utilise JWT Bearer Token
         * Priorité 1 : Traité en PREMIER
         */
        @Bean
        @Order(1)
        public SecurityFilterChain apiSecurityFilterChain(
                        HttpSecurity http,
                        KeycloakRoleConverter keycloakRoleConverter,
                        JwtUserSyncFilter jwtUserSyncFilter) throws Exception {

                http
                                .securityMatcher("/api/**")
                                .csrf(csrf -> csrf.disable())

                                .authorizeHttpRequests(auth -> auth
                                                .anyRequest().authenticated())

                                .oauth2ResourceServer(oauth2 -> oauth2
                                                .jwt(jwt -> jwt
                                                                .jwtAuthenticationConverter(keycloakRoleConverter)))

                                .addFilterAfter(jwtUserSyncFilter, AuthorizationFilter.class);

                return http.build();
        }

        @Bean
        @Order(2)
        public SecurityFilterChain webSecurityFilterChain(
                        HttpSecurity http,
                        ClientRegistrationRepository clientRegistrationRepository) throws Exception {

                http
                                .csrf(csrf -> csrf.disable())

                                .authorizeHttpRequests(auth -> auth
                                                .requestMatchers("/", "/index", "/login", "/error", "/test-alive")
                                                .permitAll()
                                                .requestMatchers("/css/**", "/js/**", "/images/**").permitAll()

                                                .requestMatchers("/projets", "/projets/**").authenticated()
                                                .requestMatchers("/administrateur/**").authenticated()
                                                .anyRequest().authenticated())

                                .oauth2Login(oauth2 -> oauth2
                                                .userInfoEndpoint(userInfo -> userInfo
                                                                .userAuthoritiesMapper(userAuthoritiesMapper()))
                                                .defaultSuccessUrl("/projets", true)
                                                .failureUrl("/login?error=true"))

                                .logout(logout -> logout
                                                .logoutUrl("/logout")
                                                .logoutSuccessHandler(
                                                                oidcLogoutSuccessHandler(clientRegistrationRepository))
                                                .invalidateHttpSession(true)
                                                .clearAuthentication(true)
                                                .deleteCookies("JSESSIONID")
                                                .permitAll());

                return http.build();
        }

        /**
         * Handler pour déconnecter l'utilisateur de Keycloak
         */
        private LogoutSuccessHandler oidcLogoutSuccessHandler(
                        ClientRegistrationRepository clientRegistrationRepository) {
                OidcClientInitiatedLogoutSuccessHandler oidcLogoutSuccessHandler = new OidcClientInitiatedLogoutSuccessHandler(
                                clientRegistrationRepository);

                oidcLogoutSuccessHandler.setPostLogoutRedirectUri("{baseUrl}");

                return oidcLogoutSuccessHandler;
        }

        private GrantedAuthoritiesMapper userAuthoritiesMapper() {
                return (authorities) -> {
                        Set<GrantedAuthority> mappedAuthorities = new HashSet<>();

                        authorities.forEach(authority -> {
                                // Keep original authorities (SCOPES, etc.)
                                mappedAuthorities.add(authority);

                                if (authority instanceof OidcUserAuthority oidcAuth) {
                                        mappedAuthorities.addAll(extractRoles(oidcAuth.getAttributes()));
                                } else if (authority instanceof OAuth2UserAuthority oauth2Auth) {
                                        mappedAuthorities.addAll(extractRoles(oauth2Auth.getAttributes()));
                                }
                        });

                        return mappedAuthorities;
                };
        }

        @SuppressWarnings("unchecked")
        private Collection<GrantedAuthority> extractRoles(Map<String, Object> attributes) {
                Map<String, Object> realmAccess = (Map<String, Object>) attributes.get("realm_access");
                if (realmAccess == null || realmAccess.isEmpty()) {
                        System.out.println("DEBUG: realm_access is null or empty");
                        return List.of();
                }
                Collection<String> roles = (Collection<String>) realmAccess.get("roles");
                if (roles == null) {
                        System.out.println("DEBUG: roles in realm_access is null");
                        return List.of();
                }

                System.out.println("DEBUG: Found roles in token: " + roles);

                return roles.stream()
                                .map(role -> new SimpleGrantedAuthority(role.toUpperCase()))
                                .collect(Collectors.toList());
        }
}