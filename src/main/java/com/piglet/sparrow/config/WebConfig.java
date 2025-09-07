package com.piglet.sparrow.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.ViewControllerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/**")
                .addResourceLocations("classpath:/static/");
    }

    @Override
    public void addViewControllers(ViewControllerRegistry registry) {
        // 匹配一级路径（如 /sparrow），转发到 index.html
        registry.addViewController("/{spring:\\w+}")
                .setViewName("forward:/index.html");
        // 匹配根路径
        registry.addViewController("/")
                .setViewName("forward:/index.html");
    }
}