# Restful-Booker API Testing (Task 1 · Part 2)

End-to-end API testing of the **Restful-Booker** hotel booking service (`https://restful-booker.herokuapp.com`), covering authentication, full CRUD operations (`POST`, `GET`, `PUT`, `DELETE`), negative/boundary test cases, and API bug reporting.

---

## Repository Contents

| File / Folder | Description |
| :--- | :--- |
| [api-testing-results.md](./api-testing-results.md) | Detailed test execution report with expected vs. actual status codes, payloads, and bug reports |
| [restful-booker.postman_collection.json](./restful-booker.postman_collection.json) | Postman Collection v2.1 containing all 9 requests, collection variables, and test assertions |
| [output/](./output) | Verified Postman execution screenshots for every test step |

---

## How to Run the Postman Collection

1. Open **Postman** and click **Import**.
2. Select [`restful-booker.postman_collection.json`](./restful-booker.postman_collection.json).
3. Run the collection using **Collection Runner** (or execute requests **1 → 5b** sequentially so `{{token}}` and `{{bookingId}}` are automatically populated by the test scripts):
   - `1. Log In (POST /auth)` stores `{{token}}`
   - `2. Create Booking (POST /booking)` stores `{{bookingId}}`
   - `4. Update Booking` and `5a. Delete Booking` authenticate via `Cookie: token={{token}}`

---

## Test Summary: Expected vs. Actual Results

| # | Scenario | Method & Endpoint | Expected Status | Actual Status | Outcome | Screenshot |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **1** | Log in (valid credentials) | `POST /auth` | `200 OK` | `200 OK` | Pass | [01-login-valid.png](./output/01-login-valid.png) |
| **2** | Create booking | `POST /booking` | `201 Created` / `200 OK` | `200 OK` | Pass | [02-create-booking.png](./output/02-create-booking.png) |
| **3** | Read booking | `GET /booking/{{bookingId}}` | `200 OK` | `200 OK` | Pass | [03-read-booking.png](./output/03-read-booking.png) |
| **4** | Update booking (`Cookie: token=...`) | `PUT /booking/{{bookingId}}` | `200 OK` | `200 OK` | Pass | [04-update-booking.png](./output/04-update-booking.png) |
| **5a** | Delete booking (`Cookie: token=...`) | `DELETE /booking/{{bookingId}}` | `200 OK` / `204 No Content` | `201 Created` | **Bug (API)** | [05a-delete-booking.png](./output/05a-delete-booking.png) |
| **5b** | Read deleted booking | `GET /booking/{{bookingId}}` | `404 Not Found` | `404 Not Found` | Pass | [05b-read-after-delete.png](./output/05b-read-after-delete.png) |
| **6a** | Negative: wrong password | `POST /auth` | `401 Unauthorized` | `200 OK` | **Bug (API)** | [06a-negative-wrong-password.png](./output/06a-negative-wrong-password.png) |
| **6b** | Negative: missing `firstname` | `POST /booking` | `400 Bad Request` | `500 Internal Server Error` | **Bug (API)** | [06b-negative-missing-firstname.png](./output/06b-negative-missing-firstname.png) |
| **6c** | Negative: update without token | `PUT /booking/1` | `401 Unauthorized` | `403 Forbidden` | **Discrepancy (API)** | [06c-negative-update-no-token.png](./output/06c-negative-update-no-token.png) |

---

## Key Bugs Identified (API Layer)

1. **`POST /booking` returns `500 Internal Server Error` when `firstname` is omitted** *(High)*  
   Expected `400 Bad Request` with a validation error; the server throws an unhandled `500` error instead.
2. **`POST /auth` returns `200 OK` on invalid credentials** *(Medium)*  
   Returns `200 OK` with `{"reason": "Bad credentials"}` instead of `401 Unauthorized`.
3. **`DELETE /booking/:id` returns `201 Created`** *(Low)*  
   Semantically incorrect status code for a delete operation (expected `200 OK` or `204 No Content`).
4. **`PUT /booking/:id` without a token returns `403 Forbidden` instead of `401 Unauthorized`** *(Low)*  
   Unauthenticated requests (missing token) should return `401 Unauthorized` rather than `403 Forbidden`.

---

## Execution Screenshots

### Positive CRUD Flow

#### 1. Log In (`POST /auth` → `200 OK`)
![Log In](./output/01-login-valid.png)

#### 2. Create Booking (`POST /booking` → `200 OK`)
![Create Booking](./output/02-create-booking.png)

#### 3. Read Booking (`GET /booking/{{bookingId}}` → `200 OK`)
![Read Booking](./output/03-read-booking.png)

#### 4. Update Booking (`PUT /booking/{{bookingId}}` → `200 OK`)
![Update Booking](./output/04-update-booking.png)

#### 5a. Delete Booking (`DELETE /booking/{{bookingId}}` → `201 Created`)
![Delete Booking](./output/05a-delete-booking.png)

#### 5b. Read After Delete (`GET /booking/{{bookingId}}` → `404 Not Found`)
![Read After Delete](./output/05b-read-after-delete.png)

---

### Negative Test Cases

#### 6a. Login With Wrong Password (`POST /auth` → `200 OK`, Expected `401`)
![Wrong Password](./output/06a-negative-wrong-password.png)

#### 6b. Create Booking Without First Name (`POST /booking` → `500 Internal Server Error`, Expected `400`)
![Missing First Name](./output/06b-negative-missing-firstname.png)

#### 6c. Update Booking Without Token (`PUT /booking/1` → `403 Forbidden`, Expected `401`)
![Update Without Token](./output/06c-negative-update-no-token.png)
