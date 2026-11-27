
INSERT INTO management_users (
                              organization_id, role_id, username, password_hash, enabled, created_at, updated_at
)
SELECT NULL, roles.id, 'platform-admin','$2a$10$zAARKmezyh1FXsrpnieiqOhCvcMrNu.rjO/W75mC7IlcJR/CTDQXe',
       true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM roles WHERE roles.name = 'PLATFORM_ADMIN';

INSERT INTO management_users (
    organization_id, role_id, username, password_hash, enabled, created_at, updated_at
)
SELECT NULL, roles.id, 'gateway-service',
       '$2a$10$FL8Yldr3EAtvsqgB7uLP/.UqbDVy2bQ3uRtCbMB2mvVXXqdSmAHeK',
       TRUE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM roles WHERE roles.name = 'GATEWAY_SERVICE';