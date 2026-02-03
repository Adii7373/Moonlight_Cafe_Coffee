package com.coding;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

@Configuration
@EnableWebMvc
@ComponentScan("com.coding")
public class Mvcconfig implements WebMvcConfigurer {
    
    @Bean
    public InternalResourceViewResolver viewResolver() {
        InternalResourceViewResolver resolver = new InternalResourceViewResolver();
        resolver.setPrefix("/WEB-INF/views/");
        resolver.setSuffix(".jsp"); // Remove .jsp since you're using .html files
        return resolver;
    }
    
    // Static files configuration - CORRECTED
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/staticfiles/**")
                .addResourceLocations("/staticfiles/");
        
        // Additional resource handlers for better organization
        registry.addResourceHandler("/Css/**")
                .addResourceLocations("/staticfiles/Css/");
        
        registry.addResourceHandler("/Js/**")
                .addResourceLocations("/staticfiles/Js/");
        
        registry.addResourceHandler("/Images/**")
                .addResourceLocations("/staticfiles/Images/");
        
    }
}