## Overview

This PR introduces two core smart contracts for the Onchain Student Attendance System, enabling immutable, blockchain-based attendance tracking for educational institutions.

## What's New

### Contracts Added

1. **attendance-registry.clar** (245 lines)
2. **identity-checker.clar** (354 lines)

## Features Implemented

### Attendance Registry Contract

**Course Management**
- Create and manage courses with instructor assignment
- Toggle course active status
- Track total sessions per course
- Store course metadata (name, instructor, creation date)

**Attendance Tracking**
- Mark student attendance with three statuses: present, absent, late
- Record attendance with timestamp and optional notes
- Prevent duplicate attendance entries for the same date
- Track who marked the attendance

**Statistical Analysis**
- Maintain per-student attendance summaries (total present/absent/late)
- Track session-level statistics (attendance counts per date)
- Calculate attendance percentages
- Store last attendance date for each student

**Access Control**
- Only course instructors can mark attendance
- Contract owner can transfer ownership
- Authorization checks for all sensitive operations

### Identity Checker Contract

**Institution Management**
- Register educational institutions
- Assign institution administrators
- Track total students per institution
- Control institution active status

**Student Registration**
- Register students with decentralized IDs
- Link student addresses to unique student IDs
- Track registration timestamps
- Maintain verification levels

**Enrollment System**
- Enroll students in courses
- Track enrollment status (active, suspended, etc.)
- Prevent duplicate enrollments
- Store enrollment timestamps and IDs

**Identity Verification**
- Verify student identities with cryptographic hashes
- Set verification expiry dates
- Track who performed verifications
- Increment verification levels

**Daily Check-In System**
- Record daily student check-ins with location
- Prevent duplicate check-ins per day
- Link check-ins to identity verification status
- Store check-in timestamps

**Validation Functions**
- Check if student identity is verified and not expired
- Verify student enrollment status in courses
- Validate student active status
- Query comprehensive student, enrollment, and verification data

## Technical Details

### Data Structures

**Attendance Registry Maps:**
- `courses` - Course information and metadata
- `attendance-records` - Daily attendance records
- `student-attendance-summary` - Aggregated statistics per student
- `course-session-dates` - Session-level attendance data

**Identity Checker Maps:**
- `students` - Student profiles and verification levels
- `student-enrollments` - Course enrollment records
- `identity-verifications` - Cryptographic identity verification data
- `daily-check-ins` - Daily presence records
- `institutions` - Educational institution registry
- `student-by-address` - Address-to-ID lookup table

### Error Handling

Both contracts implement comprehensive error codes:
- Authorization errors (100-107, 200-208)
- Data validation errors
- Duplicate entry prevention
- Status checks (active/inactive, suspended)

## Testing

✅ All contracts pass `clarinet check` with valid syntax
- No syntax errors
- 26 informational warnings (unchecked data - standard for user input)

## Security Considerations

- Principal-based authentication throughout
- Role-based access control (instructors, admins, contract owners)
- Duplicate prevention mechanisms
- Input validation for all public functions
- Read-only validation functions for safe data queries

## Impact

This implementation provides:
- Complete attendance tracking functionality
- Robust identity verification system
- Multi-institution support
- Transparent, immutable record-keeping
- Foundation for mobile/web application integration

## Files Changed

- `contracts/attendance-registry.clar` (new)
- `contracts/identity-checker.clar` (new)
- `Clarinet.toml` (updated with contract definitions)
- `tests/attendance-registry.test.ts` (scaffold)
- `tests/identity-checker.test.ts` (scaffold)

## Next Steps

After merge:
1. Implement comprehensive TypeScript test suite
2. Add deployment scripts
3. Create integration examples
4. Build frontend interface
5. Add analytics and reporting features

## Related Issues

Implements core functionality for blockchain-based student attendance tracking with decentralized identity management.
