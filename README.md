# postgresql-build

personal postgresql container builds with vchord and pgvector for a shared homelab database (immich, nextcloud, paperless-ngx, etc).

## builds

| build | target            | postgresql | vectorchord | pgvector |
| :---- | :---------------- | :--------- | :---------- | :------- |
| #2    | immich <= v3.4.3  | 18         | 1.1.1+      | 0.8.5    |
| #4    | immich >= v4      | 18         | 1.5.0       | 1.0.0    |

## notes

- shared db constraint: keeping the main instance on postgresql 18 so nextcloud and paperless-ngx stay compatible.
- immich v5 will require postgresql 19. waiting for nextcloud and paperless-ngx to support it (or splitting immich into its own db container).
- extensions preload: shared_preload_libraries=vchord,vector
