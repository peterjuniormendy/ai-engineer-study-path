# Week 3 · Saturday

> Sort your user stories into "unit test" vs "integration test" and explain why.

## Story: signup

| Criterion                                | Unit / Integration | Why                                                       | Endpoint     |
| ---------------------------------------- | ------------------ | --------------------------------------------------------- | ------------ |
| user create an account with valid email. | integration        | this action requires database access                      | POST /signup |
| Email must be unique.                    | integration        | this action requires database access for email uniqueness | POST /signup |
| Email must be valid                      | Unit               | data in, answer out                                       | POST /signup |

## Story: signin

| Criterion                           | Unit / Integration | Why                                                           | Endpoint                 |
| ----------------------------------- | ------------------ | ------------------------------------------------------------- | ------------------------ |
| User signin with email and password | Integration        | Action requires database access                               | POST /signin             |
| Change signed in user password      | Integration        | Action requires signin and database action                    | /users/:user_id/password |
| Reset user password                 | Integration        | Action requires reset If that email exists, we've sent a link | /reset-password          |
| Delete user account                 | Integration        | Action requires signin and database action                    | /users/:user_id          |

## Story: add a property

| Criterion                             | Unit / Integration | Why                                                                          | Endpoint         |
| ------------------------------------- | ------------------ | ---------------------------------------------------------------------------- | ---------------- |
| Seller add a valid property           | Unit & Integration | Action requires signin, but checking property validity is data in answer out | POST /properties |
| Negative bedrooms are invalid         | Unit               | Data in answer out                                                           | POST /properties |
| Bedroom count must be a valid number  | Unit               | Data in answer out                                                           | POST /properties |
| Provided price must be a valid number | Unit               | Data in answer out                                                           | POST /properties |

## Story: update property

| Criterion                                  | Unit / Integration | Why                                          | Endpoint                       |
| ------------------------------------------ | ------------------ | -------------------------------------------- | ------------------------------ |
| Seller can only update a property they own | integration        | action requires signin and a database action | PATCH /properties/:property_id |

## Story: delete property

| Criterion                                  | Unit / Integration | Why                                         | Endpoint                        |
| ------------------------------------------ | ------------------ | ------------------------------------------- | ------------------------------- |
| Seller can only delete a property they own | integration        | action requires login and a database action | DELETE /properties/:property_id |

## Story: update property status

| Criterion                                                   | Unit / Integration | Why                                 | Endpoint                              |
| ----------------------------------------------------------- | ------------------ | ----------------------------------- | ------------------------------------- |
| Seller marks sold properties as sold                        | Integration        | Action requires signin and database | PATCH /properties/:property_id/status |
| Sold properties marked with sold badge and enquiry disabled | Unit               | Data in answer out                  | GET /properties/:property_id          |
| Sold properties removed after 7 days                        | Unit & Integration | Requires database action            | GET /properties/:property_id          |

## Story: upload a property images

| Criterion                                     | Unit / Integration | Why                                        | Endpoint                             |
| --------------------------------------------- | ------------------ | ------------------------------------------ | ------------------------------------ |
| Seller or owner can upload images             | Integration        | Action requires signin and database access | POST /properties/:property_id/images |
| Images file type is png, jpeg or webP         | Unit               | Data in answer out                         | POST /properties/:property_id/images |
| Minimum image size is 50KB and maximum is 5MB | Unit               | Data in answer out                         | POST /properties/:property_id/images |
| Maximum images per perperty is 20             | Integration        | Action requires database access            | POST /properties/:property_id/images |

## Story: get property enquiry

| Criterion                      | Unit / Integration | Why                          | Endpoint                               |
| ------------------------------ | ------------------ | ---------------------------- | -------------------------------------- |
| Seller get enquiry on property | integration        | action requires HTTP request | GET /properties/:property_id/enquiries |

## Story: reply to enquiries

| Criterion                                       | Unit / Integration | Why                                 | Endpoint                                                    |
| ----------------------------------------------- | ------------------ | ----------------------------------- | ----------------------------------------------------------- |
| seller can reply to enquiries on their property | Integration        | Action requires signin and database | POST /properties/:property_id/enquiries/:enquiry_id/replies |
| Property must not be sold                       | Unit               | Data in answer out                  | POST /properties/:property_id/enquiries                     |

## Story: view properties

| Criterion                                                             | Unit / Integration | Why                          | Endpoint                     |
| --------------------------------------------------------------------- | ------------------ | ---------------------------- | ---------------------------- |
| Buyer view a property                                                 | Integration        | Action requires HTTP request | GET /properties              |
| Sold properties marked with sold badge for 7 days after which removed | Unit               | Data in answer out           | GET /properties/:property_id |

## Story: search properties

| Criterion                                                         | Unit / Integration | Why                | Endpoint        |
| ----------------------------------------------------------------- | ------------------ | ------------------ | --------------- |
| Buyer search or filter properties by location, price and bedrooms | Unit               | Data in answer out | GET /properties |
| Buyer get no properties if the search criteria is not avialable   | Unit               | Data in answer out | GET /properties |

## Story: send enquiry

| Criterion                                    | Unit / Integration | Why                                 | Endpoint                                |
| -------------------------------------------- | ------------------ | ----------------------------------- | --------------------------------------- |
| Buyer can only send an enquiry on a property | Integration        | Action requires signin and database | POST /properties/:property_id/enquiries |
| Buyer must be signin to their account        | Integration        | Action requires signin              | POST /properties/:property_id/enquiries |

## Story: get notification

| Criterion                                                    | Unit / Integration | Why                                        | Endpoint                                                    |
| ------------------------------------------------------------ | ------------------ | ------------------------------------------ | ----------------------------------------------------------- |
| Buyer can only get notified on a property they enquiry about | Integration        | Action requires signin and database access | GET /properties/:property_id/enquiries/:enquiry_id/replies  |
| Buyer must be signin to their account                        | Integration        | Action requires signin                     | POST /properties/:property_id/enquiries/:enquiry_id/replies |

# NOTE

Signup, "valid email": checking that an email looks valid (has an @, a domain and so on) is data in, answer out. Only "is it already taken?" needs the database. That row is really Unit, and your new uniqueness row is the integration test.
