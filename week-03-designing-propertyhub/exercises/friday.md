# Week 3 · Friday

> For 3 endpoints, write example request and response JSON by hand.

<!-- 1. Get properties -->

POST propertyHub.com/api/properties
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
"success": False,
"message": "Properties not found.",
}

<!-- 2. send property enquiry -->
<!-- 3. Mark property as sold -->
