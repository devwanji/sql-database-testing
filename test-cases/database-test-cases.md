# Database Test Cases

## Customer Data Tests

| ID | Test Case | Expected Result | Status |
|---|---|---|---|
| DB-001 | Verify customer records | 4 customers returned | PASS |
| DB-002 | Check duplicate customer emails | 0 duplicates | PASS |
| DB-003 | Identify customers without orders | David identified | PASS |
| DB-004 | Check for missing customer emails | 0 missing emails | PASS |

## Order Data Tests

| ID | Test Case | Expected Result | Status |
|---|---|---|---|
| DB-005 | Check for orphan orders | 0 orphan orders | PASS |
| DB-006 | Check invalid order values | 0 invalid records | PASS |
| DB-007 | Verify order total calculations | 0 incorrect totals | PASS |
| DB-008 | Verify record counts | 4 customers, 4 orders | PASS |
| DB-009 | Verify customers with orders | 4 orders, 3 customers with orders | PASS |

## Database Integrity Tests

| ID | Test Case | Expected Result | Status |
|---|---|---|---|
| DB-010 | Verify NOT NULL constraint | Invalid customer rejected | PASS |
| DB-011 | Verify rejected customer was not inserted | 0 records found | PASS |
| DB-012 | Verify foreign key constraint | Invalid order rejected | PASS |

## Defect Detection Test

| ID | Test Case | Expected Result | Status |
|---|---|---|---|
| DB-013 | Detect incorrect order total | Incorrect total identified | PASS |
| DB-014 | Restore corrected order total | No incorrect totals remain | PASS |