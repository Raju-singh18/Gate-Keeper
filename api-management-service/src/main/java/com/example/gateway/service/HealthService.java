package com.example.gateway.service;

import com.example.gateway.dto.responseDto.HealthResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class HealthService {

    private final JdbcTemplate jdbcTemplate;

    public String getHealth(){
        String databaseStatus = "Down";

        try {
          Integer result =  jdbcTemplate.queryForObject("SELECT 1", Integer.class);

            if(Integer.valueOf(1).equals(result)){
                databaseStatus = "UP";
            }

        }
        catch (Exception e){
            System.out.println("MySQL Health check failed " + e.getMessage());
        }

       return databaseStatus;
    }
}
