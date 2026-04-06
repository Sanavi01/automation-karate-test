# Spec: product-and-user-api-tests

status: APPROVED

## Summary
This spec covers public API testing for Automation Exercise across product listing and user account lifecycle endpoints. It validates the happy path for listing products, creating users, updating users, and deleting users, plus negative coverage for unsupported methods, invalid routes, missing required fields, duplicate data, and invalid credentials.

## Domain
products, users

## Scope
**In scope:**
- GET `/productsList` to retrieve the public products catalog
- POST `/createAccount` to register a new user
- PUT `/updateAccount` to update an existing user
- DELETE `/deleteAccount` to remove an existing user
- Response body validation using `responseCode`, `message`, and payload structure

**Out of scope:**
- Authentication flows using tokens or Bearer auth
- Brand search and product search endpoints
- User detail lookup by email
- Admin-only or protected operations

## Scenarios

### Scenario 1: Get products list successfully
| Field | Value |
|-------|-------|
| Method | `GET` |
| Endpoint | `/productsList` |
| Preconditions | No special precondition; endpoint must be available publicly |
| Input | No request body |
| Expected Status | `200` |
| Response Assertions | `response.responseCode == 200`, `response.products != null`, `each response.products matches schema` |
| Tags | `@smoke @products` |

### Scenario 2: POST to products list is not allowed
| Field | Value |
|-------|-------|
| Method | `POST` |
| Endpoint | `/productsList` |
| Preconditions | Endpoint exists but does not support POST |
| Input | No request body |
| Expected Status | `200` |
| Response Assertions | `response.responseCode == 405`, `response.message contains 'not supported'` |
| Tags | `@negative @products` |

### Scenario 3: Invalid products route returns not found
| Field | Value |
|-------|-------|
| Method | `GET` |
| Endpoint | `/productsLists` |
| Preconditions | Route does not exist |
| Input | Invalid path segment |
| Expected Status | `404` |
| Response Assertions | HTTP status is `404` |
| Tags | `@negative @products` |

### Scenario 4: Create user account successfully
| Field | Value |
|-------|-------|
| Method | `POST` |
| Endpoint | `/createAccount` |
| Preconditions | Email must not be registered yet |
| Input | Data file: `data/users/create-user-request.json` with dynamic unique email |
| Expected Status | `200` |
| Response Assertions | `response.responseCode == 201`, `response.message == 'User created!'` |
| Tags | `@smoke @users` |

### Scenario 5: Create user with already registered email
| Field | Value |
|-------|-------|
| Method | `POST` |
| Endpoint | `/createAccount` |
| Preconditions | Email already exists in the system |
| Input | Existing email from a previously created user |
| Expected Status | `200` |
| Response Assertions | `response.responseCode == 400`, `response.message == 'Email already exists!'` |
| Tags | `@negative @users` |

### Scenario 6: Create user without required fields
| Field | Value |
|-------|-------|
| Method | `POST` |
| Endpoint | `/createAccount` |
| Preconditions | Request body is missing one or more mandatory fields |
| Input | Data file: `data/users/create-user-request.json` with required fields removed |
| Expected Status | `200` |
| Response Assertions | `response.responseCode == 400`, `response.message contains 'required'` |
| Tags | `@negative @users` |

### Scenario 7: Update user account successfully
| Field | Value |
|-------|-------|
| Method | `PUT` |
| Endpoint | `/updateAccount` |
| Preconditions | User exists and valid email/password were already created |
| Input | Data file: `data/users/update-user-request.json` with same email/password and updated fields |
| Expected Status | `200` |
| Response Assertions | `response.responseCode == 200`, `response.message == 'User updated!'` |
| Tags | `@regression @users` |

### Scenario 8: Update non-existent user account
| Field | Value |
|-------|-------|
| Method | `PUT` |
| Endpoint | `/updateAccount` |
| Preconditions | Email is not registered |
| Input | Data file: `data/users/update-user-request.json` with unknown email |
| Expected Status | `200` |
| Response Assertions | `response.responseCode == 404`, `response.message contains 'not found'` |
| Tags | `@negative @users` |

### Scenario 9: Update user without mandatory credentials
| Field | Value |
|-------|-------|
| Method | `PUT` |
| Endpoint | `/updateAccount` |
| Preconditions | Request body is missing email or password |
| Input | Data file: `data/users/update-user-request.json` with credentials removed |
| Expected Status | `200` |
| Response Assertions | `response.responseCode == 400`, `response.message contains 'required'` |
| Tags | `@negative @users` |

### Scenario 10: Delete user account successfully
| Field | Value |
|-------|-------|
| Method | `DELETE` |
| Endpoint | `/deleteAccount` |
| Preconditions | User exists with valid email/password |
| Input | Form fields: email and password from the created user |
| Expected Status | `200` |
| Response Assertions | `response.responseCode == 200`, `response.message == 'Account deleted!'` |
| Tags | `@regression @users` |

### Scenario 11: Delete account with invalid credentials
| Field | Value |
|-------|-------|
| Method | `DELETE` |
| Endpoint | `/deleteAccount` |
| Preconditions | Email exists but password is incorrect, or credentials do not match |
| Input | Form fields: valid email with invalid password |
| Expected Status | `200` |
| Response Assertions | `response.responseCode == 404`, `response.message matches a not-found or bad-request style error` |
| Tags | `@negative @users` |

### Scenario 12: Delete non-existent user account
| Field | Value |
|-------|-------|
| Method | `DELETE` |
| Endpoint | `/deleteAccount` |
| Preconditions | Email is not registered |
| Input | Form fields: unknown email with any password |
| Expected Status | `200` |
| Response Assertions | `response.responseCode == 404`, `response.message contains 'not found'` |
| Tags | `@negative @users` |

## Data Requirements
- `data/users/create-user-request.json` - Registration payload used to create a new user with dynamic email
- `data/users/update-user-request.json` - Update payload used to modify an existing user
- `helpers/common.js` - Dynamic helpers for generating unique emails and other random values
- Reuse the created email and password across update and delete scenarios

## Schema Requirements
- `schemas/products/product.schema.json` - Schema for each product item returned in `response.products`
- `schemas/users/user-response.schema.json` - Generic response schema for create, update, and delete flows

## Helper Requirements
- `helpers/common.js` - Generate unique email values such as `test_${timestamp}@mail.com`

## Risks
- The public API may return HTTP `200` even when the business response indicates an error, so assertions must focus on `responseCode` and `message`
- Error message text may vary slightly across negative scenarios, especially for invalid credentials
- The live delete-account behavior for invalid credentials returned `404` during implementation, so the spec follows the observed API behavior
- Because the API is public, availability and rate stability can vary during execution

## Approval Criteria
- [ ] All happy path scenarios are defined
- [ ] At least 2 negative scenarios per endpoint
- [ ] Data requirements are documented
- [ ] Schema requirements are documented
- [ ] Domain is identified