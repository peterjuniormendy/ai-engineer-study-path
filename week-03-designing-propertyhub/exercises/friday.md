# Week 3 · Friday

> For 3 endpoints, write example request and response JSON by hand.

<!-- 1. Get properties -->

GET propertyHub.com/api/properties?location=Birmingham&max_price=300000
Content-Type: application/json
Accept: application/json

<!-- Success -->

200 OK
Content-Type: application/json
{
"success": true,
"message": "Your properties request is successful.",
"data": [{
"id": 3,
"name": "running house",
"location": "birmingham",
"price": 300000,
"bedrooms": 4,
"bathrooms": 4,
"type": "Semi-detached",
"is_new_build": true,
"status": "active"
}]
}

<!-- Empty search result -->

200 OK
Content-Type: application/json

{
"success": true,
"message": "No properties found matching your search criteria.",
"data": []
}

<!-- Request -->

GET /api/properties/:property_id
Content-Type: application/json
Accept: application/json

<!-- Error -->

404 Not found
Content-Type: application/json
{
"success": false,
"message": "Property not found.",
"data": null
}

<!-- 2. send property enquiry -->

POST propertyHub.com/api/properties/:property_id/enquiries
Content-Type: application/json
Authorization: Bearer <access_token>
Accept: application/json

{
"message": "Hello, I am interested in this property. Is it still available, and can I arrange a viewing?"
}

<!-- Success -->

201 Created
Content-Type: application/json

{
"success": true,
"message": "Your property enquiry has been submitted successfully.",
"data": {
"id": 1,
"property_id": 102,
"message": "Hello, I am interested in this property. Is it still available, and can I arrange a viewing?",
"created_at": "2026-12-30T17:43:00.000Z"
}
}

<!-- User not authenticated -->

401 Unauthorized
{
"success": false,
"message": "Authentication is required to submit this enquiry."
}

<!-- Property already sold -->

409 Conflict
Content-Type: application/json
{
"success": false,
"message": "This property has already been sold and is no longer accepting enquiries.",
"data": null
}

<!-- 3. Mark property as sold -->

PATCH propertyHub.com/api/properties/:property_id/status
Content-Type: application/json
Authorization: Bearer <access_token>
Accept: application/json

{
"status": "sold"
}

<!-- Success -->

200 OK
Content-Type: application/json

{
"success": true,
"message": "Property successfully marked as sold.",
"data": {
"id": 102,
"name": "Modern 3-Bedroom House",
"status": "sold",
"updated_at": "2026-12-30T17:43:00.000Z",
"sold_at": "2026-12-30T17:43:00.000Z"
}
}

<!-- User is not the property owner -->

403 Forbidden
{
"success": false,
"message": "You are not authorised to mark this property as sold. Only the property owner can perform this action."
}

<!-- User is not authenticated -->

401 Unauthorized
Content-Type: application/json

{
"success": false,
"message": "Authentication is required to mark this property as sold."
}
