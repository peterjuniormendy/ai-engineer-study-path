# Week 3 · Wednesday

> List the endpoints you think needs (method + path).

# SYSTEM GENERALS

POST /signup
POST /signin
PATCH /update-password/:user_id
POST /reset-password/:user_email
DELETE /delete-user/:user_id

# SELLER

POST /properties
PATCH /properties/:property_id
DELETE /properties/:property_id
POST /properties/:property_id/images
DELETE /properties/:property_id/images
DELETE /properties/:property_id/images/:image_id
PATCH /properties/:property_id/status
GET /favourites
GET /favourites/property_id

# OWNER

PATCH /properties/:property_id/status

# BUYER

GET /properties
GET /properties/:property_id
POST /favourites/:property_id
DELETE /favourites/:property_id
GET /favourites
GET /favourites/property_id
POST /enquiry/:property_id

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
