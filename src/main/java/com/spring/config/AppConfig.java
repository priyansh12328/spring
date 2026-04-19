package com.spring.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.JavaMailSenderImpl;
import org.springframework.web.multipart.MultipartResolver;
import org.springframework.web.multipart.support.StandardServletMultipartResolver;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import org.springframework.web.servlet.view.InternalResourceViewResolver;
import org.springframework.web.servlet.view.JstlView;

import java.util.Properties;

@Configuration
@EnableWebMvc
@ComponentScan(basePackages = "com.spring")
public class AppConfig implements WebMvcConfigurer {

    // ==================== VIEW RESOLVER ====================
    @Bean
    public InternalResourceViewResolver viewResolver() {
        InternalResourceViewResolver resolver = new InternalResourceViewResolver();
        resolver.setViewClass(JstlView.class);
        resolver.setPrefix("/WEB-INF/views/");
        resolver.setSuffix(".jsp");
        return resolver;
    }

    // ==================== STATIC RESOURCES ====================
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/css/**").addResourceLocations("/WEB-INF/css/");
        registry.addResourceHandler("/js/**").addResourceLocations("/WEB-INF/js/");
        // Place your real images inside src/main/webapp/WEB-INF/images/
        registry.addResourceHandler("/images/**").addResourceLocations("/WEB-INF/images/");
    }

    // ==================== MULTIPART (FILE UPLOAD) ====================
    @Bean
    public MultipartResolver multipartResolver() {
        return new StandardServletMultipartResolver();
    }

    // ==================== MAIL SENDER ====================
    @Bean
    public JavaMailSender mailSender() {
        JavaMailSenderImpl mailSender = new JavaMailSenderImpl();
        
        String host = System.getenv("MAIL_HOST");
        String port = System.getenv("MAIL_PORT");
        String username = System.getenv("MAIL_USERNAME");
        String password = System.getenv("MAIL_PASSWORD");

        // Fallback for local development (using your provided credentials)
        mailSender.setHost(host != null ? host : "smtp.gmail.com");
        mailSender.setPort(port != null ? Integer.parseInt(port) : 587);
        mailSender.setUsername(username != null ? username : "labnexdiagnostic@gmail.com");
        mailSender.setPassword(password != null ? password : "vmgy nzya fiio rmdb");

        Properties props = mailSender.getJavaMailProperties();
        props.put("mail.transport.protocol", "smtp");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.debug", "false");
        return mailSender;
    }

   
    @Autowired
    public HibernateConfig hibernateConfig;
}
