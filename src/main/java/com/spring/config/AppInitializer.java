package com.spring.config;

import jakarta.servlet.MultipartConfigElement;
import jakarta.servlet.ServletRegistration;
import org.springframework.web.servlet.support.AbstractAnnotationConfigDispatcherServletInitializer;

public class AppInitializer extends AbstractAnnotationConfigDispatcherServletInitializer {

    @Override
    protected Class<?>[] getRootConfigClasses() {
        return new Class<?>[]{HibernateConfig.class};
    }

    @Override
    protected Class<?>[] getServletConfigClasses() {
        return new Class<?>[]{AppConfig.class};
    }

    @Override
    protected String[] getServletMappings() {
        return new String[]{"/"};
    }

    // Enable multipart/file upload support
    @Override
    protected void customizeRegistration(ServletRegistration.Dynamic registration) {
        // max file: 20MB, max request: 40MB, file-size threshold: 0 (always write to disk)
        registration.setMultipartConfig(
            new MultipartConfigElement(null, 20971520L, 41943040L, 0)
        );
    }
}
