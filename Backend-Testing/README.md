# Backend Testing — Task 1 (Part 3 of 3)

**Target API:** `https://restful-booker.herokuapp.com`  
**Focus Areas:** Business Rule Validation & Saved Data Integrity (`POST /booking` + `GET /booking/{id}`)

---

## Overview

This repository contains the deliverables for **Task 1 · Part 3 · Backend Testing**. The objective is to verify two core backend responsibilities without direct database access—using `POST /booking` to submit test payloads and `GET /booking/{id}` to inspect what was actually persisted:

1. **Rules:** Does the server reject invalid or nonsensical data cleanly (`400 Bad Request`)?
2. **Saved Data:** Does the server store and return the exact fields submitted without silent alteration or corruption?

---

## Project Structure

| File | Description |
|------|-------------|
| [booking-notes.md](./booking-notes.md) | Detailed notes for all 4 booking scenarios (payload sent, data saved, field-by-field comparison, and acceptance verdict). |
| [bug-reports.md](./bug-reports.md) | Formal bug reports (`BUG-BE-01` – `BUG-BE-03`) marked as **Backend**, complete with reproduction steps, expected vs. actual results, environment, evidence, severity, and priority. |
| [run-backend-tests.ps1](./run-backend-tests.ps1) | Automated PowerShell script to execute all 4 test cases live against the API. |
| [output/backend-test-results.png](./output/backend-test-results.png) | Verified terminal output screenshot from running `run-backend-tests.ps1`. |

---

## Test Scenarios & Results Summary

| # | Scenario | Input Highlight | Status (`POST` / `GET`) | What Was Saved | Should Accept? | Result / Bug |
|---|----------|-----------------|-------------------------|----------------|----------------|--------------|
| 1 | **Normal Booking** | Valid names, `totalprice: 250`, `2026-12-20` → `2026-12-25` | `200 OK` / `200 OK` | Exact match across all fields | **Yes** | Pass |
| 2 | **Negative Price** | `totalprice: -100` | `200 OK` / `200 OK` | `totalprice: -100` | **No** | Fail — [`BUG-BE-01`](./bug-reports.md#bug-be-01--backend-server-accepts-negative-totalprice-when-creating-a-booking) |
| 3 | **Checkout Before Check-in** | `checkin: 2026-12-25`, `checkout: 2026-12-20` | `200 OK` / `200 OK` | `checkin: 2026-12-25`, `checkout: 2026-12-20` | **No** | Fail — [`BUG-BE-02`](./bug-reports.md#bug-be-02--backend-server-accepts-checkout-date-earlier-than-checkin-date) |
| 4 | **Text Price** | `totalprice: "abc"` | `200 OK` / `200 OK` | `totalprice: null` (silent corruption) | **No** | Fail — [`BUG-BE-03`](./bug-reports.md#bug-be-03--backend-server-accepts-non-numeric-string-for-totalprice-and-silently-stores-null) |

---

## Running the Tests (Live Demo)

### Prerequisites
- Windows PowerShell (5.1 or later)
- Internet access to `https://restful-booker.herokuapp.com`

### Run All 4 Test Cases
```powershell
cd c:\BENIEX\TASK-27\Backend-Testing
powershell -ExecutionPolicy Bypass -File .\run-backend-tests.ps1
```

### Verified Terminal Output
![Backend Test Results](./output/backend-test-results.png)
