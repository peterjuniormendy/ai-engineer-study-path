# Week 3 · Wednesday

> List the endpoints you think needs (method + path).

# SYSTEM GENERALS

POST /signup - BUYERS | SELLERS/OWNER | ADMIN
POST /signin - BUYERS | SELLERS/OWNER | ADMIN
PATCH /users/:user_id/password - BUYERS | SELLERS/OWNER | ADMIN
POST /reset-password - BUYERS | SELLERS/OWNER | ADMIN
DELETE /users/:user_id - BUYERS | SELLERS/OWNER | ADMIN

# SELLER

POST /properties - SELLERS/OWNER ONLY
PATCH /properties/:property_id - SELLERS/OWNER ONLY
DELETE /properties/:property_id - SELLERS/OWNER ONLY
POST /properties/:property_id/images - SELLERS/OWNER ONLY
DELETE /properties/:property_id/images - SELLERS/OWNER ONLY - FOR ALL IMAGES
DELETE /properties/:property_id/images/:image_id - SELLERS/OWNER ONLY
PATCH /properties/:property_id/status - SELLERS/OWNER ONLY
GET /properties/:property_id/enquiries - SELLERS/OWNER ONLY

# BUYER

GET /properties - BUYERS | SELLERS/OWNER
GET /properties/:property_id - BUYERS | SELLERS/OWNER
POST /favourites/:property_id - BUYER ONLY
DELETE /favourites/:property_id - BUYER ONLY
GET /favourites - BUYER ONLY
GET /favourites/:property_id - BUYER ONLY
POST /properties/:property_id/enquiries - BUYER ONLY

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
