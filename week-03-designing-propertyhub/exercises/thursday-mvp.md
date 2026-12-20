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

As a seller I want add a property, so that buyers can view and buy it.

Acceptance criteria:

- a seller can only signup for an account as a seller.
- a seller must signin into his/her account to sell a property
- a seller can only add a valid property into his/her account and must be signin.
- a seller can only update a property in his/her account and must be signin.
- a seller can only delete a property in his/her account and must be sign in.
- a seller can only upload a maximum of 20 property images into his/her added property in their account and must be signin.
- a seller can only delete a property image/s in his/her account and must be signin.
- a seller can only get an anquiry of a property in his/her account on property that is not yet sold.
- a seller can only change a property status in his/her account and must be signin.

# Buyer

As a buyer, I want to view properties with their complete detail. So that i can buy it.

Acceptance criteria:

- a buyer can only view a valid property that is not sold.
- a buyer can search or filter properties.
- a buyer can only send an enquiry on a property if he/she is signin to their account.
- a buyer can only get notifications on property he/she send enquiry about and must be signin to their account.

# Out of scope

- only a buyer can add favourites properties and must signin into their account.
- only a buyer can delete favourites properties and must signin into their account.
  only a buyer can get favourites properties must signin into their account.

- only an active/valid user account can be deactivated by either the admin or the owner.
- caching because dataset is small at launch; revisit when listings exceed ~100
- Pagination because dataset is small at launch; revisit when listings exceed ~100
- rate: because number of users are small at launch; revisit when users exceed ~50

# Nice to have later

- user chat panel because it does not affect the underline function of the app although it will streamline the sales processes between sellers and buyers. Both buyers and sellers must be signin to their accounts.
- AI chatbot because it does not affect the underline function of the app although it will help buyers make informed decisions. Both buyers and sellers must be signin to their accounts.
- user chat history because it does not affect the underline function of the app however allows users to have their previous chat history for reference. User must be signin to their account.
