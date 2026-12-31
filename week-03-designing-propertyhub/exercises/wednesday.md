# Week 3 · Wednesday

> List the endpoints you think needs (method + path).

# SYSTEM GENERALS

POST /signup - ANYONE
POST /signin - ANYONE
PATCH /users/:user_id/password - OWNER
POST /reset-password - ANYONE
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
POST /properties/:property_id/enquiries/:enquiry_id/replies - OWNER ONLY

# BUYER

GET /properties - ANYONE
GET /properties/:property_id - ANYONE
POST /users/:user_id/favourites/:property_id - BUYERS + OWNER
DELETE /users/:user_id/favourites/:property_id - OWNER ONLY
GET /users/:user_id/favourites - OWNER ONLY
GET /users/:user_id/favourites/:property_id - OWNER ONLY
POST /properties/:property_id/enquiries - BUYERS
GET /users/:user_id/notifications - OWNER ONLY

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

# NOTE

When someone enters an email that isn't registered, reply "If that email exists, we've sent a link"
