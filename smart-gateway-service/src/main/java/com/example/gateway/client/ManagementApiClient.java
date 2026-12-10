package com.example.gateway.client;

import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;

@Component
public class ManagementApiClient {

    private final RestClient restClient;
    private final String username;
    private final String password;

    public ManagementApiClient()

}
