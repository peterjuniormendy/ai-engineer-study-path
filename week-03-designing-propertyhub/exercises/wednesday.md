# Week 3 · Wednesday

> List the endpoints you thin needs (method + path).

# SYSTEM GENERALS

POST /signup
POST /signin
PATCH /update-password/user_id
POST /reset-password/user_id
DELETE /delete-user/user_id

# SELLER

POST /propertyhub/create-property
PATCH /update-property/:property_id
DELETE /delete-property/:property_id
POST /property/:property_id/images
DELETE /property/:property_id/images
PATCH /property/:property_id/status

# BUYER

GET /properties
GET /property/:property_id
POST /favourites/:property_id
DELETE /favourites/:property_id
GET /favourites
POST /enqiry/:property_id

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
