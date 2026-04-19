package com.spring.config;

import com.spring.entity.Patient;
import com.spring.service.PatientService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Collection;


@Service
public class CustomUserDetailsService implements UserDetailsService {

    @Autowired
    private PatientService patientService;

    @Override
    public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {
        Patient patient = patientService.findByEmail(email);
        
        if (patient == null) {
            throw new UsernameNotFoundException("Patient not found with email: " + email);
        }

        com.spring.entity.User user = patient.getUser();
        if (user == null) {
            throw new UsernameNotFoundException("User account not found for patient: " + email);
        }

        Collection<GrantedAuthority> authorities = new ArrayList<>();
        
        // Assign roles based on user role
        authorities.add(new SimpleGrantedAuthority("ROLE_" + user.getRole().toString()));

        return User.builder()
                .username(user.getEmail())
                .password(user.getPassword())
                .authorities(authorities)
                .accountExpired(false)
                .accountLocked(false)
                .credentialsExpired(false)
                .disabled(false)
                .build();
    }

    
    public UserDetails loadUserByUsernameWithValidation(String email) throws UsernameNotFoundException {
        Patient patient = patientService.findByEmail(email);
        
        if (patient == null) {
            throw new UsernameNotFoundException("Patient not found with email: " + email);
        }

        com.spring.entity.User user = patient.getUser();
        if (user == null) {
            throw new UsernameNotFoundException("User account not found for patient: " + email);
        }

        if (!user.isVerified()) {
            throw new UsernameNotFoundException("Email not verified for: " + email);
        }

        Collection<GrantedAuthority> authorities = new ArrayList<>();
        authorities.add(new SimpleGrantedAuthority("ROLE_" + user.getRole().toString()));

        return User.builder()
                .username(user.getEmail())
                .password(user.getPassword())
                .authorities(authorities)
                .accountExpired(false)
                .accountLocked(false)
                .credentialsExpired(false)
                .disabled(false)
                .build();
    }
}
