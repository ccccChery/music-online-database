# Music Online Database

This repository contains the database design and SQL schema files for the Music Online project.

## Project Overview

Music Online is a multi-role online vinyl trading platform.  
The database supports the main business flows for:

- normal users
- retailers
- administrators
- product browsing and listing management
- cart and checkout workflow
- order and payment status management
- retailer application and review flow

The schema design was organized toward third normal form (3NF) to keep entity relationships clear and reduce redundancy.

## Repository Structure

- `001_schema_overview.md`  
  Database structure overview and design notes

- `010_roles_reference.sql`  
  Role reference data

- `020_users_schema.sql`  
  Users table schema

- `030_admins_schema.sql`  
  Admin accounts table schema

- `040_users_roles_schema.sql`  
  User-role relationship schema

- `050_retailer_applications_schema.sql`  
  Retailer application workflow schema

- `060_vinyls_schema.sql`  
  Vinyl product schema

- `070_carts_schema.sql`  
  Shopping cart schema

- `080_cart_items_schema.sql`  
  Cart item schema

- `090_orders_schema.sql`  
  Order schema

- `100_order_items_schema.sql`  
  Order item schema

- `900_seed_placeholder.sql`  
  Seed data placeholder

## Suggested Import Order

Import the files in numeric order:

1. `010_roles_reference.sql`
2. `020_users_schema.sql`
3. `030_admins_schema.sql`
4. `040_users_roles_schema.sql`
5. `050_retailer_applications_schema.sql`
6. `060_vinyls_schema.sql`
7. `070_carts_schema.sql`
8. `080_cart_items_schema.sql`
9. `090_orders_schema.sql`
10. `100_order_items_schema.sql`
11. `900_seed_placeholder.sql`

## Related Repositories

- Backend: `music-online-backend`
- Frontend: `music-online-web`

## Notes

- This repository focuses on schema design and SQL-based structure management.
- Structural changes should be reflected in the SQL files.
- GUI tools may be used for inspection, but schema changes should remain traceable in SQL.
