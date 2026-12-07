package com.example.gateway.dto.requestDto;

import com.example.gateway.entity.Organization;
import com.example.gateway.entity.OrganizationStatus;
import lombok.Getter;
import lombok.NonNull;
import lombok.Setter;

@Getter
@Setter
public class OrganizationStatusRequest {

    @NonNull
    private OrganizationStatus status;

}
