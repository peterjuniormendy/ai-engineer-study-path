# Week 3 notes

## Teach-back (Wednesday)

_Explain this week's main concept in your own words, as if training a new starter._

## Questions for review

-

## What was hard

## Wireframe gaps to resolve

1. Things you ruled out that appear anyway
   Listings: pagination. On Thursday you wrote "Pagination: dataset is small at launch". Either remove it, or move it out of the out-of-scope list.
   Signin: social login and remember me. Neither is in any story or endpoint.
   Header: theme. It isn't in your stories.
   Detail, create listing: description. There's no description column in your ER diagram. Is it in or out? Then make the schema and the screens agree.
   My account: address and cover image. Neither has a column either.
2. MVP stories with nowhere to happen
   My account (the big one): your core loop ends with the buyer contacts the seller. Where does a seller see the enquiries on their properties, and reply? Where does a buyer see their replies or notifications? Also, change password and delete account are both MVP stories. Bonus question: should a buyer and a seller even see the same account page?
   Signin: reset password is an MVP story, but there's no "Forgot password?" link.
   Detail: the enquiry button. Your POST needs a message. Where does the buyer type it?
   Detail: the sold state. You've labelled STATUS, but draw what the badge and the disabled enquiry button look like when a property is sold. That's a Sunday rule.
3. Empty boxes: label what goes inside
   Listings filters: which ones? Your API takes location, max_price and min bedrooms. And what does the SEARCH box search, if the filters already cover location?
   Listing cards: what's on one card? Image, price, location, bedrooms, sold badge?
   Listings with no results: draw it. You wrote a contract for it on Friday.
   Create listing form: list the fields, matching your properties table. Where does the "max 20 images / 5 MB / PNG, JPEG or WebP" error appear?
   Create listing, "property status settings": a new listing starts as active, and you have a separate PATCH .../status endpoint for marking it sold. Does this box belong on the create screen?
4. Header when logged out

"Notifications" and "profile" only make sense once you're signed in. What does a visitor (ANYONE, from Wednesday) see in that corner?
