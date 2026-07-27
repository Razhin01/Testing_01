# 🐛 Defect Tracking Log (bug-reports.md)

### [BUG-001] Authentication Bypass via SQL Injection
- **Severity**: Critical
- **Priority**: High
- **Steps to Reproduce**:
  1. Navigate to the application login screen.
  2. Input `admin' OR '1'='1` into the username field.
  3. Enter any random string into the password field.
  4. Click the "Login" button.
- **Expected Result**: System rejects the entry and presents an invalid credentials error.
- **Actual Result**: User bypasses authentication entirely and is logged into the admin dashboard.

---

### [BUG-002] Negative Balance Allowed via Data Overflow Boundary
- **Severity**: High
- **Priority**: High
- **Steps to Reproduce**:
  1. Navigate to the Transfer Funds interface.
  2. Enter the maximum boundary transaction threshold amount ($10,000).
  3. Initiate the transfer process.
- **Expected Result**: Transaction completes normally if funds exist, otherwise fails gracefully.
- **Actual Result**: Balance drops into an unvalidated negative integer state without throwing an alert.
