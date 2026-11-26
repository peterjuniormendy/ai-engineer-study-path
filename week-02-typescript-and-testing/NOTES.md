# Week 2 notes

## Teach-back (Wednesday)

_Explain this week's main concept in your own words, as if training a new starter._

Type Predicate: A type predicate is only as trustworthy as the checks inside it.

## Sunday

Question 1: what's the difference between your two objects?
property is annotated to the Property type literal which already have pre-defined properties. So type bedrooms as bedroms is property will throw a compilation error that bedroms does not exist in type Property. whiles, In myProperty typeScript is add implicite types on the properties. Meaning misselling bedrooms will still work as work because it will see bedroms as just a normal property. But try to access property.bedrooms will throw an error that bedrooms does not exist.

Question 2: which fields of Property should be optional according to your own rules.
name,
price,
bathrooms,
type,
area

| Field     | Required or optional? | Why                                                |
| --------- | --------------------- | -------------------------------------------------- |
| id        | required              | my rule: every property must have a valid ID       |
| name      | not required          | name can be missing in my rule                     |
| location  | required              | filterByLocation and searchProperty calls it       |
| price     | not required          | price can be missing in my rule but must be number |
| bedrooms  | required              | my rule: every property must have valid bedrooms   |
| bathrooms | not required          | bathrooms can be missing in my rule                |
| type      | not required          | type can be missing in my rule                     |
| area      | not required          | area can be missing in my rule                     |

## Questions for review

What is hoisting in JavaScript?
This is the process by which JavaScript processed delarations before executing the code. Example of this is function declaration.

```
greeting() // greeting is called before declaration and it works.

function greeting() {
console.log('Hello, World')
}

```

NOTE: if two function declarations share a name, the last one wins everywhere, even above it in the file.
Arrow functions behave differently. They are not hoisted

example:

```
sayGreeting() // Error: Cannot access ‘sayGreeting’ before initialization.
const sayGreeting  = () => {
    console.log('Hello, World')
}

NOTE: const variables are hoisted, meaning JavaScript knows the name exists, but they aren’t initialised until their line runs. The gap in between is called the temporal dead zone.
```

-

## What was hard

- NOTE: never comment out a failing test to get a green run. Either the test is wrong, so fix the test, or the code is wrong, so fix the code
