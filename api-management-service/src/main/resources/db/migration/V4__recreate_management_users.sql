
CREATE TABLE management_users (
                                  id BIGINT NOT NULL AUTO_INCREMENT,
                                  organization_id BIGINT,
                                  role_id BIGINT NOT NULL,
                                  username VARCHAR(100) NOT NULL,
                                  password_hash VARCHAR(255) NOT NULL,
                                  enabled BOOLEAN NOT NULL DEFAULT TRUE,
                                  created_at DATETIME(6) NOT NULL,
                                  updated_at DATETIME(6) NOT NULL,

                                  CONSTRAINT pk_management_users PRIMARY KEY (id),
                                  CONSTRAINT uk_management_users_username UNIQUE (username),
                                  CONSTRAINT uk_management_users_organization UNIQUE (organization_id),

                                  CONSTRAINT fk_management_users_organization
                                      FOREIGN KEY (organization_id)
                                          REFERENCES organizations (id),

                                  CONSTRAINT fk_management_users_role
                                      FOREIGN KEY (role_id)
                                          REFERENCES roles (id)
);

INSERT INTO management_users (
    organization_id,
    role_id,
    username,
    password_hash,
    enabled,
    created_at,
    updated_at
)
SELECT
    NULL,
    roles.id,
    'platform-admin',
    '$2y$10$E/Qaay/8upXkzOQivswrx.i9qy/DkCljpmBCfZZpLIDCo.SZnNybO',
    TRUE,
    CURRENT_TIMESTAMP(6),
    CURRENT_TIMESTAMP(6)
FROM roles
WHERE roles.name = 'PLATFORM_ADMIN';

INSERT INTO management_users (
    organization_id,
    role_id,
    username,
    password_hash,
    enabled,
    created_at,
    updated_at
)
SELECT
    NULL,
    roles.id,
    'gateway-service',
    '$2y$10$kgkpKYK3zLNzLV54ObZbee68JvjRjy79J6kATSfD0grUXKDd6jxOO',
    TRUE,
    CURRENT_TIMESTAMP(6),
    CURRENT_TIMESTAMP(6)
FROM roles
WHERE roles.name = 'GATEWAY_SERVICE';
