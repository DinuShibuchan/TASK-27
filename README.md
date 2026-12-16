# TASK-27 — Backend, API & UI Testing (Task 1)

**Date:** 16-12-2026  
**Scope:** Task 1 (Parts 1, 2, and 3) — UI Testing, API Testing, and Backend Testing  

---

## Overview

This repository contains all deliverables, test cases, bug reports, automated scripts, Postman collections, screenshots, and recordings for **Task 1**, organized into three dedicated folders—one for each testing layer:

| Task | Layer | Folder | Target Application | Tools Used | Deliverables |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Task 1 · Part 1 of 3** | **UI Testing** | [`UI-Testing/`](./UI-Testing/) | [`www.saucedemo.com`](https://www.saucedemo.com) | Google Chrome & DevTools | 6 test cases (3 positive, 3 negative), 10 `[UI]` bug reports, 14 screenshots, 1 session video |
| **Task 1 · Part 2 of 3** | **API Testing** | [`API-Testing/`](./API-Testing/) | [`restful-booker.herokuapp.com`](https://restful-booker.herokuapp.com) | Postman | Postman Collection v2.1 (9 requests), expected vs. actual results, 4 `[API]` bugs, 9 screenshots |
| **Task 1 · Part 3 of 3** | **Backend Testing** | [`Backend-Testing/`](./Backend-Testing/) | [`restful-booker.herokuapp.com`](https://restful-booker.herokuapp.com) | PowerShell (`Invoke-RestMethod`) | 4 booking validation & data integrity notes, 3 `[Backend]` bug reports, runnable `.ps1` script, terminal screenshot |

---

## Repository Structure

```text
TASK-27/
├── README.md                                          # Main evaluator guide (this file)
├── UI-Testing/                                        # Task 1 · Part 1 of 3 (UI Testing)
│   ├── README.md                                      # UI testing overview, test matrix & bug index
│   ├── test-cases.md                                  # 6 detailed test cases (TC-01 to TC-06)
│   ├── bug-reports.md                                 # 10 [UI] bug reports (BUG-01 to BUG-10)
│   └── output/                                        # 14 screenshots + full session recording (.mp4)
├── API-Testing/                                       # Task 1 · Part 2 of 3 (API Testing)
│   ├── README.md                                      # API testing overview & screenshot walkthrough
│   ├── api-testing-results.md                         # Expected vs. actual results & [API] bug reports
│   ├── restful-booker.postman_collection.json         # Importable Postman Collection v2.1
│   └── output/                                        # 9 Postman execution screenshots
└── Backend-Testing/                                   # Task 1 · Part 3 of 3 (Backend Testing)
    ├── README.md                                      # Backend testing overview & live run guide
    ├── booking-notes.md                               # Notes for all 4 bookings (sent vs. saved vs. verdict)
    ├── bug-reports.md                                 # 3 [Backend] bug reports (BUG-BE-01 to BUG-BE-03)
    ├── run-backend-tests.ps1                          # Live PowerShell script to reproduce all 4 tests
    └── output/                                        # Verified terminal output screenshot
```

---

## Task Breakdown

### 1. Task 1 · Part 1 of 3 — UI Testing ([`UI-Testing/`](./UI-Testing/))

**Objective:** Test the online shop [`www.saucedemo.com`](https://www.saucedemo.com) across three user accounts (password: `secret_sauce`) to establish a working baseline and uncover UI, functional, and validation bugs:
- `standard_user` — Baseline working account
- `problem_user` — Account with visual, sorting, cart, and form-input defects
- `error_user` — Account with JavaScript errors, alert dialogs, and checkout blockers

**Key Files:**
- [UI Testing README](./UI-Testing/README.md)
- [Test Cases (`test-cases.md`)](./UI-Testing/test-cases.md) — 6 test cases: `TC-01` (Login, negative), `TC-02` (Sorting, positive), `TC-03` (Cart add/remove, positive), `TC-04` (Empty cart checkout, negative), `TC-05` (Missing postal code, negative), `TC-06` (End-to-end checkout, positive)
- [Bug Reports (`bug-reports.md`)](./UI-Testing/bug-reports.md) — 10 `[UI]` bug reports (`BUG-01` through `BUG-10`)
- [Evidence (`output/`)](./UI-Testing/output/) — 14 screenshots and [`saucedemo-ui-testing-session.mp4`](./UI-Testing/output/saucedemo-ui-testing-session.mp4)

---

### 2. Task 1 · Part 2 of 3 — API Testing ([`API-Testing/`](./API-Testing/))

**Objective:** Test the Restful-Booker API (`https://restful-booker.herokuapp.com`) using Postman across authentication, full CRUD operations, and negative scenarios, comparing expected vs. actual HTTP status codes and payloads.

**Key Files:**
- [API Testing README](./API-Testing/README.md)
- [API Testing Results (`api-testing-results.md`)](./API-Testing/api-testing-results.md) — Detailed expected vs. actual status codes, payloads, and `[API]` bug reports
- [Postman Collection (`restful-booker.postman_collection.json`)](./API-Testing/restful-booker.postman_collection.json) — 9 requests (`1. Log In` → `5b. Read After Delete` + `6a`–`6c` negative tests) with collection variables (`{{token}}`, `{{bookingId}}`) and test assertions
- [Evidence (`output/`)](./API-Testing/output/) — 9 Postman execution screenshots (`01-login-valid.png` through `06c-negative-update-no-token.png`)

**How to Run in Postman:**
1. Open **Postman** → **Import** → select [`API-Testing/restful-booker.postman_collection.json`](./API-Testing/restful-booker.postman_collection.json).
2. Run via **Collection Runner** (or execute requests `1` → `5b` in order so `{{token}}` and `{{bookingId}}` populate automatically).

---

### 3. Task 1 · Part 3 of 3 — Backend Testing ([`Backend-Testing/`](./Backend-Testing/))

**Objective:** Verify server-side business rules and saved data integrity on `https://restful-booker.herokuapp.com` by submitting payloads via `POST /booking` and reading them back with `GET /booking/{id}`:
1. **Normal Booking** — Valid fields (`totalprice: 250`, `2026-12-20` → `2026-12-25`) → **Pass** (exact match)
2. **Negative Price** — `totalprice: -100` → **Fail** (`200 OK`, stored `-100`) → `BUG-BE-01`
3. **Checkout Before Check-in** — `checkin: 2026-12-25`, `checkout: 2026-12-20` → **Fail** (`200 OK`, stored invalid date range) → `BUG-BE-02`
4. **Text Price** — `totalprice: "abc"` → **Fail** (`200 OK`, silently corrupted and stored as `null`) → `BUG-BE-03`

**Key Files:**
- [Backend Testing README](./Backend-Testing/README.md)
- [Booking Notes (`booking-notes.md`)](./Backend-Testing/booking-notes.md) — Field-by-field comparison of what was sent, what was saved, and whether the server should have accepted it
- [Bug Reports (`bug-reports.md`)](./Backend-Testing/bug-reports.md) — 3 `[Backend]` bug reports (`BUG-BE-01` to `BUG-BE-03`)
- [Live Test Script (`run-backend-tests.ps1`)](./Backend-Testing/run-backend-tests.ps1) — Reproduces all 4 test cases live
- [Terminal Output (`output/backend-test-results.png`)](./Backend-Testing/output/backend-test-results.png)

**How to Run Live Demo (Windows PowerShell 5.1+):**
```powershell
cd .\Backend-Testing
powershell -ExecutionPolicy Bypass -File .\run-backend-tests.ps1
```

---

## Consolidated Bug Summary (All Layers)

All bugs discovered across Task 1 are tagged by layer (`[UI]`, `[API]`, or `[Backend]`):

| Layer | ID | Summary | Severity | Details |
| :--- | :--- | :--- | :---: | :--- |
| `[UI]` | **BUG-01** | Incorrect product images displayed for all items (`problem_user`) | Medium | [`UI-Testing/bug-reports.md`](./UI-Testing/bug-reports.md) |
| `[UI]` | **BUG-02** | Product sorting dropdown does not reorder products (`problem_user`) | Medium | [`UI-Testing/bug-reports.md`](./UI-Testing/bug-reports.md) |
| `[UI]` | **BUG-03** | Selecting sort option triggers JS alert and fails to sort (`error_user`) | High | [`UI-Testing/bug-reports.md`](./UI-Testing/bug-reports.md) |
| `[UI]` | **BUG-04** | Remove button on inventory page does not remove item (`problem_user`) | High | [`UI-Testing/bug-reports.md`](./UI-Testing/bug-reports.md) |
| `[UI]` | **BUG-05** | Remove button on inventory throws `Uncaught Error` (`error_user`) | High | [`UI-Testing/bug-reports.md`](./UI-Testing/bug-reports.md) |
| `[UI]` | **BUG-06** | Typing in Last Name overwrites First Name and blocks checkout (`problem_user`) | Critical | [`UI-Testing/bug-reports.md`](./UI-Testing/bug-reports.md) |
| `[UI]` | **BUG-07** | Typing in Last Name throws `TypeError` and leaves field empty (`error_user`) | High | [`UI-Testing/bug-reports.md`](./UI-Testing/bug-reports.md) |
| `[UI]` | **BUG-08** | Finish button on Checkout Overview throws `TypeError` (`error_user`) | Critical | [`UI-Testing/bug-reports.md`](./UI-Testing/bug-reports.md) |
| `[UI]` | **BUG-09** | Checkout is allowed with an empty cart (all 3 users) | Medium | [`UI-Testing/bug-reports.md`](./UI-Testing/bug-reports.md) |
| `[UI]` | **BUG-10** | Add to cart fails for 3 products; About link returns 404 (`problem_user`, `error_user`) | High | [`UI-Testing/bug-reports.md`](./UI-Testing/bug-reports.md) |
| `[API]` | **API-01** | `POST /booking` returns `500 Internal Server Error` when `firstname` is omitted (expected `400`) | High | [`API-Testing/api-testing-results.md`](./API-Testing/api-testing-results.md) |
| `[API]` | **API-02** | `POST /auth` returns `200 OK` on invalid credentials (expected `401 Unauthorized`) | Medium | [`API-Testing/api-testing-results.md`](./API-Testing/api-testing-results.md) |
| `[API]` | **API-03** | `DELETE /booking/:id` returns `201 Created` (expected `200 OK` / `204 No Content`) | Low | [`API-Testing/api-testing-results.md`](./API-Testing/api-testing-results.md) |
| `[API]` | **API-04** | `PUT /booking/:id` without token returns `403 Forbidden` instead of `401 Unauthorized` | Low | [`API-Testing/api-testing-results.md`](./API-Testing/api-testing-results.md) |
| `[Backend]` | **BUG-BE-01** | Server accepts negative `totalprice` (`-100`) and persists it | High | [`Backend-Testing/bug-reports.md`](./Backend-Testing/bug-reports.md) |
| `[Backend]` | **BUG-BE-02** | Server accepts `checkout` date earlier than `checkin` date | High | [`Backend-Testing/bug-reports.md`](./Backend-Testing/bug-reports.md) |
| `[Backend]` | **BUG-BE-03** | Server accepts non-numeric string (`"abc"`) for `totalprice` and silently stores `null` | High | [`Backend-Testing/bug-reports.md`](./Backend-Testing/bug-reports.md) |
