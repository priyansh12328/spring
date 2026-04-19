package com.spring.config;

import java.util.Properties;

import javax.sql.DataSource;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;
import org.springframework.orm.jpa.JpaTransactionManager;
import org.springframework.orm.jpa.LocalContainerEntityManagerFactoryBean;
import org.springframework.orm.jpa.SharedEntityManagerCreator;
import org.springframework.orm.jpa.vendor.HibernateJpaVendorAdapter;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.annotation.EnableTransactionManagement;

import com.zaxxer.hikari.HikariDataSource;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;

@Configuration
@EnableTransactionManagement
@ComponentScan("com.spring")
public class HibernateConfig {
	
	@Bean
	public DataSource dataSource() {
		HikariDataSource hds = new HikariDataSource();
		// Externalize database configuration for Cloud Deployment (Render)
		String jdbcUrl = System.getenv("DB_URL");
		String username = System.getenv("DB_USERNAME");
		String password = System.getenv("DB_PASSWORD");

		// Fallback for local development
		if (jdbcUrl == null) jdbcUrl = "jdbc:mysql://localhost:3306/itep16";
		if (username == null) username = "root";
		if (password == null) password = "root";

		hds.setJdbcUrl(jdbcUrl);
		hds.setDriverClassName("com.mysql.cj.jdbc.Driver");
		hds.setUsername(username);
		hds.setPassword(password);
		
		// Optimization for production
		hds.setMaximumPoolSize(10);
		hds.setMinimumIdle(2);
		hds.setIdleTimeout(300000);
		hds.setConnectionTimeout(20000);
		
		return hds;
	}
	
	@Bean
	@Primary
	public LocalContainerEntityManagerFactoryBean entityManagerFactory(DataSource ds) {
			LocalContainerEntityManagerFactoryBean lcem = new LocalContainerEntityManagerFactoryBean();
			lcem.setDataSource(ds);
			lcem.setPackagesToScan("com.spring.entity");
			lcem.setJpaVendorAdapter(new HibernateJpaVendorAdapter());
			
			Properties properties = new Properties();
			properties.put("hibernate.hbm2ddl.auto","update");
			properties.put("hibernate.show_sql",true);
			properties.put("hibernate.format_sql",true);
			properties.put("hibernate.dialect","org.hibernate.dialect.MySQLDialect");
			
			lcem.setJpaProperties(properties);
			return lcem;
	}
	
	@Bean
	public EntityManager entityManager(EntityManagerFactory emf) {
		return SharedEntityManagerCreator.createSharedEntityManager(emf);
	}
	
	@Bean
	public PlatformTransactionManager jpaTransactionManager(EntityManagerFactory emf) {
		return new JpaTransactionManager(emf);
	}
	
}