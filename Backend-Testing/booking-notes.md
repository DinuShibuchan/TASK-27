# Task 1 · Part 3 · Backend Testing: Booking Notes

**Target Application:** `https://restful-booker.herokuapp.com`  
**Endpoints Used:** `POST /booking` (create) and `GET /booking/{id}` (read back)  
**Test Date:** 2026-12-16  

---

## Summary Table

| # | Scenario | Booking ID | POST Status | What Was Sent (Key Field) | What Was Saved (Read Back) | Should Server Accept? |
|---|----------|------------|-------------|---------------------------|----------------------------|-----------------------|
| 1 | Normal booking | `403` | `200 OK` | Valid names, `totalprice: 250`, `2026-12-20` → `2026-12-25` | Exact match on all fields | **Yes** |
| 2 | Negative price | `410` | `200 OK` | `totalprice: -100` | `totalprice: -100` | **No** (Bug: missing rule) |
| 3 | Checkout before check-in | `422` | `200 OK` | `checkin: 2026-12-25`, `checkout: 2026-12-20` | `checkin: 2026-12-25`, `checkout: 2026-12-20` | **No** (Bug: missing rule) |
| 4 | Text price (`"abc"`) | `430` | `200 OK` | `totalprice: "abc"` | `totalprice: null` | **No** (Bug: missing rule + silent data corruption) |

---

## Booking 1: Normal Booking (Control / Happy Path)

### 1. What Was Sent (`POST /booking`)
```json
{
  "firstname": "Aarav",
  "lastname": "Sharma",
  "totalprice": 250,
  "depositpaid": true,
  "bookingdates": {
    "checkin": "2026-12-20",
    "checkout": "2026-12-25"
  },
  "additionalneeds": "Breakfast"
}
```
- **Response Status:** `200 OK`
- **Created Booking ID:** `403`

### 2. What Was Saved (`GET /booking/403`)
```json
{
  "firstname": "Aarav",
  "lastname": "Sharma",
  "totalprice": 250,
  "depositpaid": true,
  "bookingdates": {
    "checkin": "2026-12-20",
    "checkout": "2026-12-25"
  },
  "additionalneeds": "Breakfast"
}
```

#### Field-by-Field Comparison
| Field | Sent | Saved | Match? |
|-------|------|-------|--------|
| `firstname` | `"Aarav"` | `"Aarav"` | Yes |
| `lastname` | `"Sharma"` | `"Sharma"` | Yes |
| `totalprice` | `250` | `250` | Yes |
| `depositpaid` | `true` | `true` | Yes |
| `bookingdates.checkin` | `"2026-12-20"` | `"2026-12-20"` | Yes |
| `bookingdates.checkout` | `"2026-12-25"` | `"2026-12-25"` | Yes |
| `additionalneeds` | `"Breakfast"` | `"Breakfast"` | Yes |

### 3. Should the Server Have Accepted It?
**Yes.** All fields are valid, logically consistent, and stored accurately without alteration or data loss.

---

## Booking 2: Negative Price (`-100`)

### 1. What Was Sent (`POST /booking`)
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
- **Response Status:** `200 OK`
- **Created Booking ID:** `410`

### 2. What Was Saved (`GET /booking/410`)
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
- The server saved `totalprice` as `-100`.

### 3. Should the Server Have Accepted It?
**No.** A hotel booking price cannot be negative. The backend should enforce a business/validation rule requiring `totalprice >= 0` (or `> 0`) and reject `-100` with `400 Bad Request` and a clear error message. *(See Bug Report: `BUG-BE-01`)*

---

## Booking 3: Checkout Before Check-in

### 1. What Was Sent (`POST /booking`)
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
- **Response Status:** `200 OK`
- **Created Booking ID:** `422`

### 2. What Was Saved (`GET /booking/422`)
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
- The server saved `checkin: "2026-12-25"` and `checkout: "2026-12-20"` even though checkout is 5 days earlier than check-in.

### 3. Should the Server Have Accepted It?
**No.** A guest cannot check out before they check in. The backend should validate that `checkout > checkin` (or `>= checkin` for same-day bookings) and reject reversed dates with `400 Bad Request`. *(See Bug Report: `BUG-BE-02`)*

---

## Booking 4: Text Price (`"abc"`)

### 1. What Was Sent (`POST /booking`)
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
- **Response Status:** `200 OK`
- **Created Booking ID:** `430`

### 2. What Was Saved (`GET /booking/430`)
```json
{
  "firstname": "Aarav",
  "lastname": "Sharma",
  "totalprice": null,
  "depositpaid": true,
  "bookingdates": {
    "checkin": "2026-12-20",
    "checkout": "2026-12-25"
  },
  "additionalneeds": "Breakfast"
}
```
- The server accepted the request and silently converted `"abc"` into `null` in the saved record.

### 3. Should the Server Have Accepted It?
**No.** Sending a non-numeric string for `totalprice` is invalid input. The server should reject `"abc"` with `400 Bad Request` and a clear type-validation error rather than silently storing `totalprice: null` (which corrupts financial/booking data). *(See Bug Report: `BUG-BE-03`)*
