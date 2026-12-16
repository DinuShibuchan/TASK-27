# Task 1 (Part 1 of 3): UI Testing — Bug Reports

All bugs below are tagged **[UI]** as required for Task 1.  
**Session Recording:** [saucedemo-ui-testing-session.mp4](file:///c:/BENIEX/TASK-27/UI-Testing/output/saucedemo-ui-testing-session.mp4) (`output/saucedemo-ui-testing-session.mp4`)

---

### BUG-01 [UI]: Incorrect product images displayed for all items (`problem_user`)
- **Severity:** Medium | **Priority:** Medium
- **Environment:**
  - **URL:** `https://www.saucedemo.com/inventory.html`
  - **Browser:** Google Chrome
  - **User / Role:** `problem_user` (Customer)
- **Steps to Reproduce:**
  1. Navigate to `https://www.saucedemo.com/`.
  2. Log in with username `problem_user` and password `secret_sauce`.
  3. Inspect the product images on `/inventory.html`.
- **Expected Result:** Each of the 6 products displays its own matching product photo (as seen with `standard_user`).
- **Actual Result:** All 6 product cards display the same incorrect dog-with-tennis-ball image instead of the actual product photos.
- **Screenshot:** [BUG-01-problem_user-broken-product-images.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-01-problem_user-broken-product-images.png) (`output/BUG-01-problem_user-broken-product-images.png`)

---

### BUG-02 [UI]: Product sorting dropdown does not reorder products (`problem_user`)
- **Severity:** Medium | **Priority:** Medium
- **Environment:**
  - **URL:** `https://www.saucedemo.com/inventory.html`
  - **Browser:** Google Chrome
  - **User / Role:** `problem_user` (Customer)
- **Steps to Reproduce:**
  1. Log in as `problem_user` / `secret_sauce`.
  2. Click the product sort dropdown in the top-right header.
  3. Select `Price (low to high)`.
- **Expected Result:** Dropdown updates to `Price (low to high)` and products reorder from `$7.99` to `$49.99`.
- **Actual Result:** Products remain in `Name (A to Z)` order (`$29.99`, `$9.99`, `$15.99`, `$49.99`, `$7.99`, `$15.99`) and the dropdown remains on `Name (A to Z)`.
- **Screenshot:** [BUG-02-problem_user-sorting-failed.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-02-problem_user-sorting-failed.png) (`output/BUG-02-problem_user-sorting-failed.png`)

---

### BUG-03 [UI]: Selecting product sort option triggers JS alert and fails to sort (`error_user`)
- **Severity:** High | **Priority:** High
- **Environment:**
  - **URL:** `https://www.saucedemo.com/inventory.html`
  - **Browser:** Google Chrome
  - **User / Role:** `error_user` (Customer)
- **Steps to Reproduce:**
  1. Log in as `error_user` / `secret_sauce`.
  2. Click the product sort dropdown in the top-right header.
  3. Select `Price (low to high)`.
- **Expected Result:** Products reorder from `$7.99` to `$49.99` without any alert or error.
- **Actual Result:** A JavaScript alert dialog pops up (`The element was filled out and it opened a dialog.`), products do not sort, and the dropdown remains `Name (A to Z)`.
- **Screenshot:** [BUG-03-error_user-sorting-alert.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-03-error_user-sorting-alert.png) (`output/BUG-03-error_user-sorting-alert.png`)

---

### BUG-04 [UI]: Remove button on inventory page does not remove item from cart (`problem_user`)
- **Severity:** High | **Priority:** High
- **Environment:**
  - **URL:** `https://www.saucedemo.com/inventory.html`
  - **Browser:** Google Chrome
  - **User / Role:** `problem_user` (Customer)
- **Steps to Reproduce:**
  1. Log in as `problem_user` / `secret_sauce`.
  2. Click **Add to cart** on `Sauce Labs Backpack` and `Sauce Labs Bike Light` (cart badge shows `2`).
  3. Click **Remove** on `Sauce Labs Backpack` on `/inventory.html`.
- **Expected Result:** `Sauce Labs Backpack` is removed from the cart, its button reverts to **Add to cart**, and the cart badge updates to `1`.
- **Actual Result:** Clicking **Remove** on `/inventory.html` has no effect; the button remains **Remove** and the cart badge stays at `2`. (Removing from `/cart.html` works.)
- **Screenshot:** [BUG-04-problem_user-remove-from-inventory-failed.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-04-problem_user-remove-from-inventory-failed.png) (`output/BUG-04-problem_user-remove-from-inventory-failed.png`)

---

### BUG-05 [UI]: Remove button on inventory page throws Uncaught Error and fails (`error_user`)
- **Severity:** High | **Priority:** High
- **Environment:**
  - **URL:** `https://www.saucedemo.com/inventory.html`
  - **Browser:** Google Chrome
  - **User / Role:** `error_user` (Customer)
- **Steps to Reproduce:**
  1. Log in as `error_user` / `secret_sauce`.
  2. Click **Add to cart** on `Sauce Labs Backpack` and `Sauce Labs Bike Light` (cart badge shows `2`).
  3. Click **Remove** on `Sauce Labs Backpack` on `/inventory.html`.
- **Expected Result:** `Sauce Labs Backpack` is removed from the cart and the cart badge updates to `1`.
- **Actual Result:** Clicking **Remove** throws `Uncaught Error: Failed to remove item from cart.` in the browser console; the button stays **Remove** and the cart badge stays `2`. (Removing from `/cart.html` works.)
- **Screenshot:** [BUG-05-error_user-remove-from-inventory-error.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-05-error_user-remove-from-inventory-error.png) (`output/BUG-05-error_user-remove-from-inventory-error.png`)

---

### BUG-06 [UI]: Typing in Last Name overwrites First Name and blocks checkout (`problem_user`)
- **Severity:** Critical | **Priority:** Critical
- **Environment:**
  - **URL:** `https://www.saucedemo.com/checkout-step-one.html`
  - **Browser:** Google Chrome
  - **User / Role:** `problem_user` (Customer)
- **Steps to Reproduce:**
  1. Log in as `problem_user` / `secret_sauce`, add `Sauce Labs Bike Light` to cart, and click **Checkout**.
  2. Enter `John` in **First Name**.
  3. Enter `Doe` in **Last Name**.
  4. Enter `12345` in **Zip/Postal Code** and click **Continue**.
- **Expected Result:** **First Name** retains `John`, **Last Name** retains `Doe`, and clicking **Continue** proceeds to `/checkout-step-two.html`.
- **Actual Result:** Typing `Doe` into **Last Name** overwrites **First Name** with `"e"` (last character typed) and leaves **Last Name** empty. Clicking **Continue** displays `Error: Last Name is required` and blocks the user from completing checkout.
- **Screenshots:**
  - [BUG-06a-problem_user-lastname-overwrites-firstname.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-06a-problem_user-lastname-overwrites-firstname.png) (`output/BUG-06a-problem_user-lastname-overwrites-firstname.png`)
  - [BUG-06b-problem_user-checkout-blocked.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-06b-problem_user-checkout-blocked.png) (`output/BUG-06b-problem_user-checkout-blocked.png`)

---

### BUG-07 [UI]: Typing in Last Name throws TypeError and leaves field empty (`error_user`)
- **Severity:** High | **Priority:** High
- **Environment:**
  - **URL:** `https://www.saucedemo.com/checkout-step-one.html`
  - **Browser:** Google Chrome
  - **User / Role:** `error_user` (Customer)
- **Steps to Reproduce:**
  1. Log in as `error_user` / `secret_sauce`, add `Sauce Labs Bike Light` to cart, and click **Checkout**.
  2. Enter `Jane` in **First Name**.
  3. Attempt to type `Doe` in **Last Name**.
- **Expected Result:** **Last Name** accepts `Doe` without errors.
- **Actual Result:** Typing in **Last Name** throws `Uncaught TypeError: Cannot read properties of undefined (reading 'value')` (3 times in console) and leaves **Last Name** empty. Validation also fails to catch the empty Last Name when clicking **Continue**.
- **Screenshot:** [BUG-07-error_user-lastname-input-error.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-07-error_user-lastname-input-error.png) (`output/BUG-07-error_user-lastname-input-error.png`)

---

### BUG-08 [UI]: Finish button on Checkout Overview throws TypeError and cannot complete order (`error_user`)
- **Severity:** Critical | **Priority:** Critical
- **Environment:**
  - **URL:** `https://www.saucedemo.com/checkout-step-two.html`
  - **Browser:** Google Chrome
  - **User / Role:** `error_user` (Customer)
- **Steps to Reproduce:**
  1. Log in as `error_user` / `secret_sauce` and add `Sauce Labs Bike Light` to cart.
  2. Go to `/checkout-step-one.html`, enter `John` in **First Name** and `12345` in **Zip/Postal Code**, and click **Continue**.
  3. On `/checkout-step-two.html`, click **Finish**.
- **Expected Result:** Order is completed and user is redirected to `/checkout-complete.html` with `Thank you for your order!`.
- **Actual Result:** Clicking **Finish** throws `Uncaught TypeError: Da.cesetRart is not a function` in the console and the user remains stuck on `/checkout-step-two.html`.
- **Screenshot:** [BUG-08-error_user-finish-button-error.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-08-error_user-finish-button-error.png) (`output/BUG-08-error_user-finish-button-error.png`)

---

### BUG-09 [UI]: Checkout is allowed with an empty cart (All users)
- **Severity:** Medium | **Priority:** Low
- **Environment:**
  - **URL:** `https://www.saucedemo.com/cart.html`
  - **Browser:** Google Chrome
  - **User / Role:** `standard_user`, `problem_user`, `error_user` (Customer)
- **Steps to Reproduce:**
  1. Log in with any of the three users and ensure the cart is empty (`0` items).
  2. Click the shopping cart icon to open `/cart.html`.
  3. Click **Checkout**.
- **Expected Result:** **Checkout** should be disabled or display a validation message preventing checkout of an empty cart.
- **Actual Result:** **Checkout** is enabled and navigates the user to `/checkout-step-one.html` with `0` items in the cart.
- **Screenshots:**
  - `standard_user`: [BUG-09a-standard_user-empty-cart-checkout.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-09a-standard_user-empty-cart-checkout.png) (`output/BUG-09a-standard_user-empty-cart-checkout.png`)
  - `problem_user`: [BUG-09b-problem_user-empty-cart-checkout.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-09b-problem_user-empty-cart-checkout.png) (`output/BUG-09b-problem_user-empty-cart-checkout.png`)
  - `error_user`: [BUG-09c-error_user-empty-cart-checkout.png](file:///c:/BENIEX/TASK-27/UI-Testing/output/BUG-09c-error_user-empty-cart-checkout.png) (`output/BUG-09c-error_user-empty-cart-checkout.png`)

---

### BUG-10 [UI]: Add to cart buttons fail for 3 specific products (`problem_user` and `error_user`)
- **Severity:** High | **Priority:** High
- **Environment:**
  - **URL:** `https://www.saucedemo.com/inventory.html`
  - **Browser:** Google Chrome
  - **User / Role:** `problem_user`, `error_user` (Customer)
- **Steps to Reproduce:**
  1. Log in as `problem_user` or `error_user` with password `secret_sauce`.
  2. Click **Add to cart** on `Sauce Labs Bolt T-Shirt`, `Sauce Labs Fleece Jacket`, or `Test.allTheThings() T-Shirt (Red)`.
- **Expected Result:** Each clicked item is added to the cart, the button changes to **Remove**, and the cart badge increments.
- **Actual Result:**
  - `problem_user`: Clicking **Add to cart** on those 3 items is unresponsive (no item added).
  - `error_user`: Clicking **Add to cart** on those 3 items throws `Uncaught Error: Failed to add item to the cart.` and does not add the items.
  - Additionally, for `problem_user`, the hamburger menu **About** link points to `https://saucelabs.com/error/404` instead of `https://saucelabs.com/`.
