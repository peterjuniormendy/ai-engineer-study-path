# User generals

As a user i want signup and login to the app

Acceptance criteria:

# signup

- user can only create an account with a valid email.

# signin

- user can only signin into his/her account with his/her email and password.
- user can only change a password he/she is signin to.
- user can only reset a password he/she is signup with.
- user can only delete an account he/she is signin to.

# Seller

- All seller actions require sign-in, and only on properties the seller owns

## Story: add a property

As a seller I want add a property, so that buyers can view and buy it.

Acceptance criteria:

- a seller can only add a valid property.
- Negative bedrooms are invalid
- A provided bedroom count must be a valid number.
- Property price is not required. If price is given, it must be a non-negative number.

## Story: update a property

As a seller I want to update property with the correct or resent information, so that buyers can get the correct information to make a decision.

Acceptance criteria:

- a seller can only update a listed property they own.

## Story: delete a property

As a seller I want to delete property that am no more in control of, so that buyers can also see what they can buy.

Acceptance criteria:

- a seller can only delete a listed property they own.

## Story: update property status

As a seller i want to change the property status of sold properties so that buyers can know it's already sold.

Acceptance criteria:

- Seller marks sold properties as sold.
- Sold properties are marked with sold badge, with the enquiry button disabled.
- Sold properties removed from listings after 7 days sale.

## Story: upload a property images

As a seller i want to uoload images of properties i am listing so that buyer can see how the property looks

Acceptance criteria:

- Only property owner or lister is allowed to upload images of the property.
- The file type of the images is png, jpeg or webP.
- Minimum file size per image is 50 KB and maximum file size per image 5 MB.
- Maximum images per perperty is 20.

## Story: get property enquiry

As a seller i want to get enquiries from buyers about the properties i listed.

Acceptance criteria:

- Only property owner or lister can get enquiry on that property.

## Story: reply to enquiries

As a seller, I want to reply to enquiries from my property.

Acceptance criteria:

- a seller can reply to enquiries on their property.
- the property must not be already sold.

# Buyer

## Story: view properties

As a buyer, I want to view properties with their complete detail. So that i can buy it.

Acceptance criteria:

- a buyer can view a property.
- sold properties will be marked with a badge for 7 days before being removed.

## Story: search properties

As a buyer, I want to search properties.

Acceptance criteria:

- a buyer can search or filter properties by location, price and bedrooms
- a buyer get no properties if the search criteria is not avialable.

## Story: send enquiry

As a buyer, I want to send an enquiry for the property i want.

Acceptance criteria:

- a buyer can only send an enquiry on a property
- the buyer must be signin to their account.

## Story: get notification

As a buyer, I want to get notifications on the properties i enquier about.

Acceptance criteria:

- a buyer can only get notifications on property he/she send enquiry about when the seller replies to the enquiry.
- The buyer must be signin to their account.

# Out of scope

- only a buyer can add favourites properties and must signin into their account. Favourites is not in mvp because it's not needed for the core loop.
- only a buyer can delete favourites properties and must signin into their account.
- only a buyer can get favourites properties must signin into their account.

- only an active/valid user account can be deactivated by either the admin or the owner if they want to pause their activity on the app or do not meet the app requirments or violate the app rules. It is not in the mvp because at lunch the user count will be small. Revisit when user count exceeds ~1000.

- caching because dataset is small at launch; revisit when listings exceed ~100
- Pagination because dataset is small at launch; revisit when listings exceed ~100
- rate limiting: because number of users are small at launch; revisit when users exceed ~50

# Nice to have later

- user chat panel because it does not affect the underline function of the app although it will streamline the sales processes between sellers and buyers. Both buyers and sellers must be signin to their accounts.
- AI chatbot because it does not affect the underline function of the app although it will help buyers make informed decisions. Both buyers and sellers must be signin to their accounts.
- user chat history because it does not affect the underline function of the app however allows users to have their previous chat history for reference. User must be signin to their account.

# NOTE

When a property is deleted, the images and enquiries will be deleted but the buyer who send the enquiry will be notified that the property has been delete or is no more avialable.
