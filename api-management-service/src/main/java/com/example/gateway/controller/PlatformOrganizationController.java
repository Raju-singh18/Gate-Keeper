package com.example.gateway.controller;

import com.example.gateway.entity.Organization;
import com.example.gateway.service.OrganizationService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/platorm/organizations")
public class PlatformOrganizationController {

    private final OrganizationService organizationService;

    public PlatformOrganizationController(OrganizationService organizationService){
        this.organizationService=organizationService;
    }

//    CRUD --> organization & tenant admin

//    1. create
    @PostMapping
    public ResponseEntity<OrganizationResponse> creae(
            @Valid @RequestBody OrganizationRequest request
    ){
        return ResponseEntity.status(HttpStatus.CREATED).body(organizationService.create(request));
    }

//    2. Read all

//    3. read one

//    4. update

//    5. patch

//    6. Delete (soft delete)

}
