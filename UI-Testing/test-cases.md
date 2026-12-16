# Task 1 (Part 1 of 3): UI Testing — Test Cases

**Target Application:** [https://www.saucedemo.com](https://www.saucedemo.com)  
**Browser:** Google Chrome (via Chrome DevTools)  
**Users Tested:** `standard_user`, `problem_user`, `error_user` (Password: `secret_sauce`)  
**Session Recording:** [saucedemo-ui-testing-session.mp4](file:///c:/BENIEX/TASK-27/UI-Testing/output/saucedemo-ui-testing-session.mp4) (`output/saucedemo-ui-testing-session.mp4`)

---

## Summary Matrix

| ID | Category | Type | Title | `standard_user` | `problem_user` | `error_user` |
| :--- | :--- | :--- | :--- | :---: | :---: | :---: |
| **TC-01** | Login | Negative | Login with valid username and invalid password | **PASS** | **PASS** | **PASS** |
| **TC-02** | Sorting | Positive | Sort products by Price (low to high) | **PASS** | **FAIL** | **FAIL** |
| **TC-03** | Cart | Positive | Add two items to cart and remove one item | **PASS** | **FAIL** | **FAIL** |
| **TC-04** | Cart | Negative | Attempt to checkout with an empty cart | **FAIL** | **FAIL** | **FAIL** |
| **TC-05** | Checkout | Negative | Submit checkout info with missing Postal Code | **PASS** | **FAIL** | **PASS*** |
| **TC-06** | Checkout | Positive | Complete full end-to-end checkout flow | **PASS** | **FAIL** | **FAIL** |

*\*Note on TC-05 for `error_user`: The expected Postal Code error appeared, but typing into Last Name threw a console `TypeError` and left Last Name empty (see BUG-07).*

---

## Detailed Test Cases

### TC-01: Login with valid username and invalid password (Negative)
- **Preconditions:** User is on the SauceDemo login page (`https://www.saucedemo.com/`), logged out.
- **Test Data:**
  - Username: `standard_user` / `problem_user` / `error_user`
  - Password: `wrong_password`
- **Steps:**
  1. Navigate to `https://www.saucedemo.com/`.
  2. Enter the username in the **Username** field.
  3. Enter `wrong_password` in the **Password** field.
  4. Click the **Login** button.
- **Expected Result:**
  - Login is rejected; user remains on `https://www.saucedemo.com/`.
  - Error message is displayed: `Epic sadface: Username and password do not match any user in this service`.
- **Actual Result & Status:**
  - `standard_user`: Error message displayed as expected; stayed on login page. — **PASS**
  - `problem_user`: Error message displayed as expected; stayed on login page. — **PASS**
  - `error_user`: Error message displayed as expected; stayed on login page. — **PASS**

---

### TC-02: Sort products by Price (low to high) (Positive)
- **Preconditions:** User is logged in and on the Products inventory page (`https://www.saucedemo.com/inventory.html`).
- **Test Data:**
  - Sort option: `Price (low to high)`
- **Steps:**
  1. Locate the product sort dropdown in the top-right header.
  2. Select `Price (low to high)`.
  3. Observe the dropdown value, product order, and any alerts/dialogs.
- **Expected Result:**
  - Dropdown displays `Price (low to high)`.
  - Products reorder in ascending order of price from `$7.99` (Sauce Labs Onesie) to `$49.99` (Sauce Labs Fleece Jacket).
  - No JavaScript alerts or errors occur.
- **Actual Result & Status:**
  - `standard_user`: Dropdown updated to `Price (low to high)` and products reordered from `$7.99` to `$49.99`. — **PASS**
  - `problem_user`: Products did **not** reorder (remained in `Name (A to Z)` order: `$29.99`, `$9.99`, `$15.99`, `$49.99`, `$7.99`, `$15.99`) and dropdown remained `Name (A to Z)`. — **FAIL** (See `BUG-02`)
  - `error_user`: Selecting the option triggered a JavaScript alert dialog (`The element was filled out and it opened a dialog.`), products did **not** sort, and dropdown remained `Name (A to Z)`. — **FAIL** (See `BUG-03`)

---

### TC-03: Add two items to cart and remove one item (Positive)
- **Preconditions:** User is logged in on `https://www.saucedemo.com/inventory.html` with an empty cart (`0` items).
- **Test Data:**
  - Items: `Sauce Labs Backpack` (`$29.99`), `Sauce Labs Bike Light` (`$9.99`)
- **Steps:**
  1. Click **Add to cart** on `Sauce Labs Backpack`.
  2. Click **Add to cart** on `Sauce Labs Bike Light`.
  3. Verify the cart badge shows `2` and both buttons changed to **Remove**.
  4. Click **Remove** on `Sauce Labs Backpack` on `/inventory.html`.
  5. Open the Cart page (`/cart.html`) and verify the remaining item.
- **Expected Result:**
  - Clicking **Remove** on `/inventory.html` removes `Sauce Labs Backpack`, updates the cart badge to `1`, and leaves only `Sauce Labs Bike Light` in `/cart.html`.
- **Actual Result & Status:**
  - `standard_user`: Both items added (`2`), clicking **Remove** on `Sauce Labs Backpack` on `/inventory.html` updated badge to `1`, and `/cart.html` showed only `Sauce Labs Bike Light`. — **PASS**
  - `problem_user`: Both items added (`2`), but clicking **Remove** on `Sauce Labs Backpack` on `/inventory.html` did nothing (button stayed **Remove**, badge stayed `2`). Removing it from `/cart.html` worked. — **FAIL** (See `BUG-04`)
  - `error_user`: Both items added (`2`), but clicking **Remove** on `Sauce Labs Backpack` on `/inventory.html` threw console error `Uncaught Error: Failed to remove item from cart.`, button stayed **Remove**, and badge stayed `2`. Removing it from `/cart.html` worked. — **FAIL** (See `BUG-05`)

---

### TC-04: Attempt to checkout with an empty cart (Negative)
- **Preconditions:** User is logged in with `0` items in the cart.
- **Test Data:** None (empty cart).
- **Steps:**
  1. Click the shopping cart icon to open `https://www.saucedemo.com/cart.html`.
  2. Verify no items are listed in the cart.
  3. Click the **Checkout** button.
- **Expected Result:**
  - Checkout should be prevented when the cart is empty (either the **Checkout** button is disabled or an error message is shown keeping the user on `/cart.html`).
- **Actual Result & Status:**
  - `standard_user`: **Checkout** button was enabled and navigated to `https://www.saucedemo.com/checkout-step-one.html` with `0` items. — **FAIL** (See `BUG-09`)
  - `problem_user`: **Checkout** button was enabled and navigated to `https://www.saucedemo.com/checkout-step-one.html` with `0` items. — **FAIL** (See `BUG-09`)
  - `error_user`: **Checkout** button was enabled and navigated to `https://www.saucedemo.com/checkout-step-one.html` with `0` items. — **FAIL** (See `BUG-09`)

---

### TC-05: Submit checkout information with missing Postal Code (Negative)
- **Preconditions:** User is logged in, has `Sauce Labs Bike Light` in the cart, and is on `https://www.saucedemo.com/checkout-step-one.html`.
- **Test Data:**
  - First Name: `Jane`
  - Last Name: `Doe`
  - Zip/Postal Code: *(empty)*
- **Steps:**
  1. Enter `Jane` in **First Name**.
  2. Enter `Doe` in **Last Name**.
  3. Leave **Zip/Postal Code** empty.
  4. Click **Continue**.
- **Expected Result:**
  - Form submission is blocked on `/checkout-step-one.html`.
  - Validation error `Error: Postal Code is required` is displayed.
- **Actual Result & Status:**
  - `standard_user`: Displayed `Error: Postal Code is required`; stayed on `/checkout-step-one.html`. — **PASS**
  - `problem_user`: Typing `Doe` into **Last Name** overwrote **First Name** with `"e"` and left **Last Name** empty. Clicking **Continue** displayed `Error: Last Name is required` instead of `Error: Postal Code is required`. — **FAIL** (See `BUG-06`)
  - `error_user`: Typing into **Last Name** threw `Uncaught TypeError: Cannot read properties of undefined (reading 'value')` and left **Last Name** empty, though `First Name` stayed `Jane`. Clicking **Continue** still displayed `Error: Postal Code is required`. — **PASS** *(with input bug; see `BUG-07`)*

---

### TC-06: Complete full end-to-end checkout flow (Positive)
- **Preconditions:** User is logged in, has `Sauce Labs Bike Light` (`$9.99`) in the cart, and is on `https://www.saucedemo.com/checkout-step-one.html`.
- **Test Data:**
  - First Name: `John`
  - Last Name: `Doe`
  - Zip/Postal Code: `12345`
- **Steps:**
  1. Enter `John` in **First Name**, `Doe` in **Last Name**, and `12345` in **Zip/Postal Code**.
  2. Click **Continue**.
  3. Verify `https://www.saucedemo.com/checkout-step-two.html` displays `Sauce Labs Bike Light`, `Item total: $9.99`, `Tax: $0.80`, and `Total: $10.79`.
  4. Click **Finish**.
- **Expected Result:**
  - Order completes and redirects to `https://www.saucedemo.com/checkout-complete.html` with confirmation `Thank you for your order!`.
- **Actual Result & Status:**
  - `standard_user`: Overview totals matched (`$9.99`, `$0.80`, `$10.79`); clicking **Finish** redirected to `/checkout-complete.html` with `Thank you for your order!`. — **PASS**
  - `problem_user`: **Last Name** input overwrote **First Name** with `"e"` and remained empty. Clicking **Continue** blocked progression with `Error: Last Name is required`. Order could not be completed. — **FAIL** (See `BUG-06`)
  - `error_user`: Proceeded to `/checkout-step-two.html` (despite empty Last Name), but clicking **Finish** threw `Uncaught TypeError: Da.cesetRart is not a function` and stayed on `/checkout-step-two.html`. Order could not be completed. — **FAIL** (See `BUG-08`)
