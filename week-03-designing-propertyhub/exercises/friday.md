# Week 3 · Friday

> For 3 endpoints, write example request and response JSON by hand.

<!-- 1. Get properties -->

GET propertyHub.com/api/properties
Content-Type: application/json
Accept: application/json

<!-- Success -->

200 Successful
Content-Type: application/json
{
"success": true,
"message": "Your properties request is successful.",
"data": [{
protery 1
},[property 2],...]
}

<!-- Error -->

404 Not found
Content-Type: application/json
{
"success": false,
"message": "Properties not found.",
}

<!-- 2. send property enquiry -->

POST propertyHub.com/api/properties/:property_id/enquiries/:enquiry_id
Content-Type: application/json
Authorization: Bearer <access_token>
Accept: application/json

{
"name": "John Doe",
"email": "john@example.com",
"phone": "+447700900123",
"message": "Hello, I am interested in this property. Is it still available, and can I arrange a viewing?",
}

<!-- Success -->

201 Created
Content-Type: application/json

{
"success": true,
"message": "Your property enquiry has been submitted successfully.",
"data": {
"id": 01,
"propertyId": 102,
"name": "John Doe",
"email": "john@example.com",
"phone": "+447700900123",
"message": "Hello, I am interested in this property. Is it still available, and can I arrange a viewing?",
"status": "pending",
"createdAt": "2026-12-30"
}
}

<!-- User not authenticated -->

{
"success": false,
"message": "Authentication is required to submit this enquiry."
}

<!-- 3. Mark property as sold -->

PATCH propertyHub.com/api/properties/:property_id
