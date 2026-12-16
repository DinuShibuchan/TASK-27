# Task 1 · Part 3 · Bug Reports

> Every bug below is marked with its layer (**Backend**) as required by Task 1 Part 3.

---

## BUG-BE-01 — [Backend] Server accepts negative `totalprice` when creating a booking

- **Layer:** Backend
- **Severity:** High
- **Priority:** High
- **Environment:**
  - **URL:** `https://restful-booker.herokuapp.com/booking`
  - **Client:** PowerShell `Invoke-WebRequest` (Windows) / REST API (`Content-Type: application/json`, `Accept: application/json`)
  - **User / Role:** Public / Unauthenticated (`POST /booking` requires no auth)

### Steps to Reproduce
1. Send a `POST` request to `https://restful-booker.herokuapp.com/booking` with `totalprice` set to `-100`:
   ```json
   {
     "firstname": "Aarav",
     "lastname": "Sharma",
     "totalprice": -100,
     "depositpaid": true,
     "bookingdates": {
       "checkin": "2026-12-20",
       "checkout": "2026-12-25"
     },
     "additionalneeds": "Breakfast"
   }
   ```
2. Note the returned `bookingid` (`410`).
3. Read the booking back via `GET https://restful-booker.herokuapp.com/booking/410`.

### Expected Result
- `POST /booking` rejects the request with HTTP `400 Bad Request` and a clear validation message (e.g., `"totalprice must be a non-negative number"`).
- No booking record is created in the database.

### Actual Result
- `POST /booking` returned `200 OK` and created booking `410`.
- `GET /booking/410` returned `200 OK` with `"totalprice": -100` persisted.

### Evidence (Observed Request / Response)
```text
POST STATUS: 200 OK
POST RESPONSE: {"bookingid":410,"booking":{"firstname":"Aarav","lastname":"Sharma","totalprice":-100,"depositpaid":true,"bookingdates":{"checkin":"2026-12-20","checkout":"2026-12-25"},"additionalneeds":"Breakfast"}}
GET /booking/410 STATUS: 200 OK
GET RESPONSE: {"firstname":"Aarav","lastname":"Sharma","totalprice":-100,"depositpaid":true,"bookingdates":{"checkin":"2026-12-20","checkout":"2026-12-25"},"additionalneeds":"Breakfast"}
```

---

## BUG-BE-02 — [Backend] Server accepts `checkout` date earlier than `checkin` date

- **Layer:** Backend
- **Severity:** High
- **Priority:** High
- **Environment:**
  - **URL:** `https://restful-booker.herokuapp.com/booking`
  - **Client:** PowerShell `Invoke-WebRequest` (Windows) / REST API (`Content-Type: application/json`, `Accept: application/json`)
  - **User / Role:** Public / Unauthenticated (`POST /booking` requires no auth)

### Steps to Reproduce
1. Send a `POST` request to `https://restful-booker.herokuapp.com/booking` where `checkout` (`2026-12-20`) is before `checkin` (`2026-12-25`):
   ```json
   {
     "firstname": "Aarav",
     "lastname": "Sharma",
     "totalprice": 250,
     "depositpaid": true,
     "bookingdates": {
       "checkin": "2026-12-25",
       "checkout": "2026-12-20"
     },
     "additionalneeds": "Breakfast"
   }
   ```
2. Note the returned `bookingid` (`422`).
3. Read the booking back via `GET https://restful-booker.herokuapp.com/booking/422`.

### Expected Result
- `POST /booking` rejects the request with HTTP `400 Bad Request` and a clear validation message (e.g., `"checkout date must be after checkin date"`).
- No booking record is created in the database.

### Actual Result
- `POST /booking` returned `200 OK` and created booking `422`.
- `GET /booking/422` returned `200 OK` with `"checkin": "2026-12-25"` and `"checkout": "2026-12-20"` persisted.

### Evidence (Observed Request / Response)
```text
POST STATUS: 200 OK
POST RESPONSE: {"bookingid":422,"booking":{"firstname":"Aarav","lastname":"Sharma","totalprice":250,"depositpaid":true,"bookingdates":{"checkin":"2026-12-25","checkout":"2026-12-20"},"additionalneeds":"Breakfast"}}
GET /booking/422 STATUS: 200 OK
GET RESPONSE: {"firstname":"Aarav","lastname":"Sharma","totalprice":250,"depositpaid":true,"bookingdates":{"checkin":"2026-12-25","checkout":"2026-12-20"},"additionalneeds":"Breakfast"}
```

---

## BUG-BE-03 — [Backend] Server accepts non-numeric string for `totalprice` and silently stores `null`

- **Layer:** Backend
- **Severity:** Critical
- **Priority:** High
- **Environment:**
  - **URL:** `https://restful-booker.herokuapp.com/booking`
  - **Client:** PowerShell `Invoke-WebRequest` (Windows) / REST API (`Content-Type: application/json`, `Accept: application/json`)
  - **User / Role:** Public / Unauthenticated (`POST /booking` requires no auth)

### Steps to Reproduce
1. Send a `POST` request to `https://restful-booker.herokuapp.com/booking` with `totalprice` set to `"abc"`:
   ```json
   {
     "firstname": "Aarav",
     "lastname": "Sharma",
     "totalprice": "abc",
     "depositpaid": true,
     "bookingdates": {
       "checkin": "2026-12-20",
       "checkout": "2026-12-25"
     },
     "additionalneeds": "Breakfast"
   }
   ```
2. Note the returned `bookingid` (`430`).
3. Read the booking back via `GET https://restful-booker.herokuapp.com/booking/430`.

### Expected Result
- `POST /booking` rejects the request with HTTP `400 Bad Request` and a clear type-validation message (e.g., `"totalprice must be a number"`).
- No booking record is created in the database.

### Actual Result
- `POST /booking` returned `200 OK` and created booking `430`.
- Instead of rejecting `"abc"`, the backend silently coerced it to `null` and saved `"totalprice": null` in the database (silent data corruption).

### Evidence (Observed Request / Response)
```text
POST STATUS: 200 OK
POST RESPONSE: {"bookingid":430,"booking":{"firstname":"Aarav","lastname":"Sharma","totalprice":null,"depositpaid":true,"bookingdates":{"checkin":"2026-12-20","checkout":"2026-12-25"},"additionalneeds":"Breakfast"}}
GET /booking/430 STATUS: 200 OK
GET RESPONSE: {"firstname":"Aarav","lastname":"Sharma","totalprice":null,"depositpaid":true,"bookingdates":{"checkin":"2026-12-20","checkout":"2026-12-25"},"additionalneeds":"Breakfast"}
```
