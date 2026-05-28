# Schema Overview

## Objective

This schema supports the first formal database design for Music Online, a vinyl marketplace prototype with:
- buyer registration and login
- retailer role application and approval
- vinyl listing management
- shopping cart
- order creation
- simulated payment confirmation
- platform administration

## Normalization Target

The schema is designed toward third normal form (3NF).

Design rules applied:
- each table represents one core subject
- approval history is separated from final role assignment
- admins are separated from normal users
- cart records are separated from submitted order records
- order items store commercial snapshots instead of depending on mutable listing values

## Core Tables

### Identity and Access
- `users`
- `admins`
- `roles`
- `users_roles`

### Retailer Approval
- `retailer_applications`

### Catalog and Commerce
- `vinyls`
- `carts`
- `cart_items`
- `orders`
- `order_items`

## Key Modeling Decisions

### 1. Admins and users are stored separately

Admins are platform operators, not marketplace participants. They do not share the normal user purchase or retailer workflow, so they are modeled in a separate `admins` table.

### 2. Role assignment is separate from role application

`retailer_applications` stores the approval workflow.  
`users_roles` stores the final granted roles.  
This avoids mixing temporary review data into the user account record.

### 3. One order belongs to one retailer

To keep retailer fulfillment and order tracking straightforward, checkout should split items by retailer.  
Each `orders` row therefore represents:
- one buyer
- one retailer
- one submitted order

### 4. Cart items and order items are different entities

`cart_items` stores pre-checkout intent.  
`order_items` stores the finalized transaction snapshot.  
This prevents later price or listing edits from corrupting historical order data.

### 5. Snapshot fields belong in order items

`order_items` stores:
- listing title snapshot
- artist snapshot
- unit price snapshot
- line total snapshot

This is intentional and does not violate 3NF because those values describe the order item at the time of purchase, not the current listing.

## Planned Status Values

### User account status
- `ACTIVE`
- `SUSPENDED`

### Retailer application fee status
- `UNPAID`
- `PAID`
- `WAIVED`

### Retailer application review status
- `PENDING`
- `APPROVED`
- `REJECTED`

### Vinyl listing status
- `ACTIVE`
- `HIDDEN`
- `REMOVED`
- `OUT_OF_STOCK`

### Order status
- `PENDING_PAYMENT`
- `PAID`
- `PROCESSING`
- `SHIPPED`
- `COMPLETED`
- `CANCELLED`

## Import Order

Recommended execution order:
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
