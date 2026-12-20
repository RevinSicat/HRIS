package com.hris.shared.config;

import java.time.Duration;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.validation.annotation.Validated;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

@Validated
@ConfigurationProperties(prefix = "hris")
public record HrisProperties(@Valid @NotNull AuthProperties auth) {

    public record AuthProperties(@NotNull Duration sessionTtl,
                                 @NotBlank String tokenPepper,
                                 @Min(16) int tokenBytes) {

    }
}