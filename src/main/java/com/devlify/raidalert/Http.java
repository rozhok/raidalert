package com.devlify.raidalert;

import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.web.client.RestClient;

import java.time.Duration;

/**
 * Single shared HTTP client. Uses the JDK's HttpURLConnection to keep the memory footprint small.
 */
public final class Http {

    public static final RestClient CLIENT = create();

    private Http() {
    }

    private static RestClient create() {
        // All jobs share one scheduler thread, so a hung request would stop alert checks
        SimpleClientHttpRequestFactory factory = new SimpleClientHttpRequestFactory();
        factory.setConnectTimeout(Duration.ofSeconds(10));
        factory.setReadTimeout(Duration.ofSeconds(20));
        return RestClient.builder().requestFactory(factory).build();
    }

}
