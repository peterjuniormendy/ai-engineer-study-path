# Week 3 · Wednesday

> List the endpoints you think needs (method + path).

# SYSTEM GENERALS

POST /signup - ANYONE
POST /signin - BUYERS | SELLERS | ADMIN
PATCH /users/:user_id/password - OWNER
POST /reset-password - BUYERS | SELLERS | ADMIN
DELETE /users/:user_id - OWNER | ADMIN

# SELLER

POST /properties - SELLERS
PATCH /properties/:property_id - OWNER ONLY
DELETE /properties/:property_id - OWNER ONLY
POST /properties/:property_id/images - OWNER ONLY
DELETE /properties/:property_id/images - OWNER ONLY - FOR ALL IMAGES
DELETE /properties/:property_id/images/:image_id - OWNER ONLY
PATCH /properties/:property_id/status - OWNER ONLY
GET /properties/:property_id/enquiries - OWNER ONLY

# BUYER

GET /properties - ANYONE
GET /properties/:property_id - ANYONE
POST /favourites/:property_id - BUYERS
DELETE /favourites/:property_id - OWNER ONLY
GET /favourites/:user_id - OWNER ONLY
GET /favourites/:property_id/:user_id - OWNER ONLY
POST /properties/:property_id/enquiries - BUYERS

# FEATURES

User permissions
Deactivate user
User verification
Notification
Caching
Pagination
Rate Limiting

# LATER

User chat panel + AI chatbot with user chat history
