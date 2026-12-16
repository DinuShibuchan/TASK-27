# API Testing Results — Restful-Booker (Task 1 · Part 2)

**Target Base URL:** `https://restful-booker.herokuapp.com`  
**Test Date:** 2026-12-16  
**Postman Collection:** [restful-booker.postman_collection.json](./restful-booker.postman_collection.json)

---

## Summary: Expected vs Actual Results

| Step | Scenario | Method & Endpoint | Expected Status | Actual Status | Result | Notes / Bug |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **1** | Log in (valid credentials) | `POST /auth` | `200 OK` | `200 OK` | **Pass** | Returned `{"token":"2889552ee5a12d8"}`. |
| **2** | Create booking | `POST /booking` | `201 Created` (or `200 OK`) | `200 OK` | **Pass (with note)** | Returned `bookingid: 459` and full booking object. REST convention prefers `201 Created`. |
| **3** | Read booking | `GET /booking/459` | `200 OK` | `200 OK` | **Pass** | Returned exact booking data sent in Step 2. |
| **4** | Update booking (with `Cookie: token=...`) | `PUT /booking/459` | `200 OK` | `200 OK` | **Pass** | `firstname` updated from `"Alice"` to `"Bob"`. |
| **5a** | Delete booking (with `Cookie: token=...`) | `DELETE /booking/459` | `200 OK` or `204 No Content` | `201 Created` | **Bug (API)** | Semantically incorrect status code (`201 Created`) for a `DELETE` request. |
| **5b** | Read deleted booking | `GET /booking/459` | `404 Not Found` | `404 Not Found` | **Pass** | Confirmed booking `459` no longer exists. |
| **6a** | Log in with wrong password | `POST /auth` | `401 Unauthorized` | `200 OK` | **Bug (API)** | Returned `200 OK` with `{"reason":"Bad credentials"}` instead of `401 Unauthorized`. |
| **6b** | Create booking without `firstname` | `POST /booking` | `400 Bad Request` | `500 Internal Server Error` | **Bug (API)** | Missing required field caused an unhandled server error (`500`) instead of `400 Bad Request`. |
| **6c** | Update booking without token | `PUT /booking/507` | `401 Unauthorized` | `403 Forbidden` | **Bug / Discrepancy (API)** | Missing auth token returned `403 Forbidden` instead of `401 Unauthorized`. |

---

## Detailed Request & Response Log

### 1. Log In (`POST /auth`)
- **Request Body:**
  ```json
  { "username": "admin", "password": "password123" }
  ```
- **Actual Status:** `200 OK`
- **Actual Response:**
  ```json
  { "token": "2889552ee5a12d8" }
  ```

### 2. Create Booking (`POST /booking`)
- **Request Body:**
  ```json
  {
    "firstname": "Alice",
    "lastname": "Tester",
    "totalprice": 250,
    "depositpaid": true,
    "bookingdates": { "checkin": "2026-12-20", "checkout": "2026-12-25" },
    "additionalneeds": "Breakfast"
  }
  ```
- **Actual Status:** `200 OK`
- **Actual Response:**
  ```json
  {
    "bookingid": 459,
    "booking": {
      "firstname": "Alice",
      "lastname": "Tester",
      "totalprice": 250,
      "depositpaid": true,
      "bookingdates": { "checkin": "2026-12-20", "checkout": "2026-12-25" },
      "additionalneeds": "Breakfast"
    }
  }
  ```

### 3. Read Booking (`GET /booking/459`)
- **Actual Status:** `200 OK`
- **Actual Response:**
  ```json
  {
    "firstname": "Alice",
    "lastname": "Tester",
    "totalprice": 250,
    "depositpaid": true,
    "bookingdates": { "checkin": "2026-12-20", "checkout": "2026-12-25" },
    "additionalneeds": "Breakfast"
  }
  ```
- **Verification:** All fields match the payload sent in Step 2.

### 4. Update Booking (`PUT /booking/459`)
- **Headers:** `Cookie: token=2889552ee5a12d8`, `Content-Type: application/json`, `Accept: application/json`
- **Request Body:** Same as Step 2 with `"firstname": "Bob"`.
- **Actual Status:** `200 OK`
- **Actual Response:**
  ```json
  {
    "firstname": "Bob",
    "lastname": "Tester",
    "totalprice": 250,
    "depositpaid": true,
    "bookingdates": { "checkin": "2026-12-20", "checkout": "2026-12-25" },
    "additionalneeds": "Breakfast"
  }
  ```

### 5. Delete Booking (`DELETE /booking/459`) & Verify (`GET /booking/459`)
- **5a (`DELETE /booking/459`):**
  - **Headers:** `Cookie: token=2889552ee5a12d8`
  - **Actual Status:** `201 Created` (`Created`)
- **5b (`GET /booking/459`):**
  - **Actual Status:** `404 Not Found`

### 6. Negative Tests ("Try to break it")
- **6a. Wrong Password (`POST /auth` with `"password": "wrongpassword"`):**
  - **Expected:** `401 Unauthorized`
  - **Actual:** `200 OK` — `{"reason":"Bad credentials"}`
- **6b. Missing `firstname` (`POST /booking` without `firstname`):**
  - **Expected:** `400 Bad Request`
  - **Actual:** `500 Internal Server Error` (empty body)
- **6c. Update Without Token (`PUT /booking/507` without `Cookie` header):**
  - **Expected:** `401 Unauthorized`
  - **Actual:** `403 Forbidden` (empty body)
  - *(Note: Temporary booking `507` was deleted afterwards via `DELETE /booking/507` -> `201 Created`.)*

---

## Bugs Found (API Layer)

1. **[API] `POST /booking` returns `500 Internal Server Error` when `firstname` is missing**
   - **Severity:** High
   - **Expected:** `400 Bad Request` with a clear validation message.
   - **Actual:** `500 Internal Server Error` (unhandled server crash on missing required field).
2. **[API] `POST /auth` returns `200 OK` on invalid credentials**
   - **Severity:** Medium
   - **Expected:** `401 Unauthorized`.
   - **Actual:** `200 OK` with `{"reason":"Bad credentials"}`. Clients checking `2xx` status codes may misinterpret failed login as success.
3. **[API] `DELETE /booking/:id` returns `201 Created`**
   - **Severity:** Low
   - **Expected:** `200 OK` or `204 No Content`.
   - **Actual:** `201 Created` (semantically incorrect for deletion).
4. **[API] `PUT /booking/:id` without auth token returns `403 Forbidden` instead of `401 Unauthorized`**
   - **Severity:** Low
   - **Expected:** `401 Unauthorized` when no authentication token is provided.
   - **Actual:** `403 Forbidden`.
