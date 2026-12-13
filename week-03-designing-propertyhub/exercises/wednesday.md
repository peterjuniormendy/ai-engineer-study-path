# Week 3 · Wednesday

> List the endpoints you think needs (method + path).

# SYSTEM GENERALS

POST /signup
POST /signin
PATCH /users/:user_id/password
POST /reset-password
DELETE /users/:user_id

# SELLER

POST /properties
PATCH /properties/:property_id
DELETE /properties/:property_id
POST /properties/:property_id/images
DELETE /properties/:property_id/images - FOR ALL IMAGES
DELETE /properties/:property_id/images/:image_id
PATCH /properties/:property_id/status - OWNER ONLY
GET /properties/:property_id/enquiries

# BUYER

GET /properties
GET /properties/:property_id
POST /favourites/:property_id
DELETE /favourites/:property_id
GET /favourites
GET /favourites/:property_id
POST /properties/:property_id/enquiries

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
