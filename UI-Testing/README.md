# UI Testing — SauceDemo (`www.saucedemo.com`)

**Task:** Task 1 (Part 1 of 3) — UI Testing  
**Target Application:** [https://www.saucedemo.com](https://www.saucedemo.com)  
**Browser:** Google Chrome (via Chrome DevTools)  
**Date:** 16-12-2026  

---

## Overview

This repository contains the manual/exploratory UI test cases, `[UI]` bug reports, screenshots, and full browser session recording for **Task 1 (Part 1 of 3): UI Testing**.

Testing was performed across three user accounts (password: `secret_sauce`) to establish a working baseline and uncover UI, functional, and validation defects:

| User | Role / Behavior |
| :--- | :--- |
| `standard_user` | Baseline account representing expected shop behavior |
| `problem_user` | Account with visual, sorting, cart, and form-input defects |
| `error_user` | Account with console/JavaScript errors, alert dialogs, and checkout blockers |

---

## Repository Structure

```text
UI-Testing/
├── README.md                                  # Project overview, test summary, and artifact index
├── test-cases.md                              # 6 detailed test cases (3 positive, 3 negative)
├── bug-reports.md                             # 10 [UI] bug reports with steps, severity, and evidence
└── output/                                    # Captured screenshots and session recording
    ├── saucedemo-ui-testing-session.mp4       # Full browser test session recording
    ├── 00-standard_user-inventory-baseline.png
    ├── 00-error_user-inventory-baseline.png
    ├── BUG-01-problem_user-broken-product-images.png
    ├── BUG-02-problem_user-sorting-failed.png
    ├── BUG-03-error_user-sorting-alert.png
    ├── BUG-04-problem_user-remove-from-inventory-failed.png
    ├── BUG-05-error_user-remove-from-inventory-error.png
    ├── BUG-06a-problem_user-lastname-overwrites-firstname.png
    ├── BUG-06b-problem_user-checkout-blocked.png
    ├── BUG-07-error_user-lastname-input-error.png
    ├── BUG-08-error_user-finish-button-error.png
    ├── BUG-09a-standard_user-empty-cart-checkout.png
    ├── BUG-09b-problem_user-empty-cart-checkout.png
    └── BUG-09c-error_user-empty-cart-checkout.png
```

---

## Test Cases Summary

Full test steps, test data, expected results, and actual results are documented in [test-cases.md](file:///c:/BENIEX/TASK-27/UI-Testing/test-cases.md).

| ID | Category | Type | Scenario | `standard_user` | `problem_user` | `error_user` |
| :--- | :--- | :--- | :--- | :---: | :---: | :---: |
| **TC-01** | Login | Negative | Login with valid username and invalid password | **PASS** | **PASS** | **PASS** |
| **TC-02** | Sorting | Positive | Sort products by Price (low to high) | **PASS** | **FAIL** | **FAIL** |
| **TC-03** | Cart | Positive | Add two items to cart and remove one from inventory | **PASS** | **FAIL** | **FAIL** |
| **TC-04** | Cart | Negative | Attempt to checkout with an empty cart (`0` items) | **FAIL** | **FAIL** | **FAIL** |
| **TC-05** | Checkout | Negative | Submit checkout info with missing Postal Code | **PASS** | **FAIL** | **PASS*** |
| **TC-06** | Checkout | Positive | Complete full end-to-end checkout flow | **PASS** | **FAIL** | **FAIL** |

*\*TC-05 on `error_user` displayed the Postal Code validation error, but typing into Last Name threw an `Uncaught TypeError` and left the field empty (`BUG-07`).*

---

## Bug Reports Summary

All defects are tagged **`[UI]`** and detailed in [bug-reports.md](file:///c:/BENIEX/TASK-27/UI-Testing/bug-reports.md).

| Bug ID | Tag | Title | Affected User(s) | Severity | Screenshot Evidence |
| :--- | :--- | :--- | :--- | :---: | :--- |
| **BUG-01** | `[UI]` | Incorrect product images displayed for all items | `problem_user` | Medium | [BUG-01-problem_user-broken-product-images.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-01-problem_user-broken-product-images.png) |
| **BUG-02** | `[UI]` | Product sorting dropdown does not reorder products | `problem_user` | Medium | [BUG-02-problem_user-sorting-failed.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-02-problem_user-sorting-failed.png) |
| **BUG-03** | `[UI]` | Selecting sort option triggers JS alert and fails to sort | `error_user` | High | [BUG-03-error_user-sorting-alert.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-03-error_user-sorting-alert.png) |
| **BUG-04** | `[UI]` | Remove button on inventory page does not remove item | `problem_user` | High | [BUG-04-problem_user-remove-from-inventory-failed.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-04-problem_user-remove-from-inventory-failed.png) |
| **BUG-05** | `[UI]` | Remove button on inventory throws `Uncaught Error` | `error_user` | High | [BUG-05-error_user-remove-from-inventory-error.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-05-error_user-remove-from-inventory-error.png) |
| **BUG-06** | `[UI]` | Typing in Last Name overwrites First Name and blocks checkout | `problem_user` | Critical | [BUG-06a](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-06a-problem_user-lastname-overwrites-firstname.png), [BUG-06b](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-06b-problem_user-checkout-blocked.png) |
| **BUG-07** | `[UI]` | Typing in Last Name throws `TypeError` and leaves field empty | `error_user` | High | [BUG-07-error_user-lastname-input-error.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-07-error_user-lastname-input-error.png) |
| **BUG-08** | `[UI]` | Finish button on Checkout Overview throws `TypeError` | `error_user` | Critical | [BUG-08-error_user-finish-button-error.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-08-error_user-finish-button-error.png) |
| **BUG-09** | `[UI]` | Checkout is allowed with an empty cart | All 3 users | Medium | [BUG-09a](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-09a-standard_user-empty-cart-checkout.png), [BUG-09b](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-09b-problem_user-empty-cart-checkout.png), [BUG-09c](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-09c-error_user-empty-cart-checkout.png) |
| **BUG-10** | `[UI]` | Add to cart fails for 3 products; About link returns 404 | `problem_user`, `error_user` | High | Recorded in [saucedemo-ui-testing-session.mp4](file:///c:/BENIEX/TASK-27/UI-Testing/output/saucedemo-ui-testing-session.mp4) |

---

## Output Artifacts

All visual evidence is stored in [output/](file:///c:/BENIEX/TASK-27/UI-Testing/output):

- **Session Video:** [saucedemo-ui-testing-session.mp4](file:///c:/BENIEX/TASK-27/UI-Testing/output/saucedemo-ui-testing-session.mp4)
- **Baseline Screenshots:**
  - [00-standard_user-inventory-baseline.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/00-standard_user-inventory-baseline.png)
  - [00-error_user-inventory-baseline.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/00-error_user-inventory-baseline.png)
- **Bug Screenshots:**
  - [BUG-01-problem_user-broken-product-images.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-01-problem_user-broken-product-images.png)
  - [BUG-02-problem_user-sorting-failed.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-02-problem_user-sorting-failed.png)
  - [BUG-03-error_user-sorting-alert.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-03-error_user-sorting-alert.png)
  - [BUG-04-problem_user-remove-from-inventory-failed.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-04-problem_user-remove-from-inventory-failed.png)
  - [BUG-05-error_user-remove-from-inventory-error.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-05-error_user-remove-from-inventory-error.png)
  - [BUG-06a-problem_user-lastname-overwrites-firstname.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-06a-problem_user-lastname-overwrites-firstname.png)
  - [BUG-06b-problem_user-checkout-blocked.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-06b-problem_user-checkout-blocked.png)
  - [BUG-07-error_user-lastname-input-error.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-07-error_user-lastname-input-error.png)
  - [BUG-08-error_user-finish-button-error.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-08-error_user-finish-button-error.png)
  - [BUG-09a-standard_user-empty-cart-checkout.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-09a-standard_user-empty-cart-checkout.png)
  - [BUG-09b-problem_user-empty-cart-checkout.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-09b-problem_user-empty-cart-checkout.png)
  - [BUG-09c-error_user-empty-cart-checkout.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-09c-error_user-empty-cart-checkout.png)
