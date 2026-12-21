# Implementation Plan - Refactor Parent Sign Up into a Single Dynamic Screen

Refactor the 3 separate parent sign up stages into a single unified file (`ParentSignupScreen`) that dynamically changes its content based on `currentStep` (1, 2, or 3), improving state management and navigation.

## User Review Required

> [!IMPORTANT]
> This refactors the parent sign-up flow into a single `ParentSignupScreen` managing state (`currentStep: 1, 2, 3`), and updates navigation from `SignupRoleScreen`.

## Proposed Changes

### [NEW] Unified Parent Sign Up Screen

#### [NEW] [parent_signup_screen.dart](file:///C:/Users/H P/StudioProjects/untitled/lib/log_in/parent_signup_screen.dart)
- Combine Stage 1 (Personal Details), Stage 2 (OTP Verification), and Stage 3 (Parental Consent) into a single stateful screen with dynamic content rendering depending on `currentStep` (1 to 3).

### [DELETE] Separate Stage Screens

#### [DELETE] [parent_signup_stage1_screen.dart](file:///C:/Users/H P/StudioProjects/untitled/lib/log_in/parent_signup_stage1_screen.dart)
#### [DELETE] [parent_signup_stage2_screen.dart](file:///C:/Users/H P/StudioProjects/untitled/lib/log_in/parent_signup_stage2_screen.dart)
#### [DELETE] [parent_signup_stage3_screen.dart](file:///C:/Users/H P/StudioProjects/untitled/lib/log_in/parent_signup_stage3_screen.dart)
- Remove old individual stage files.

### Navigation Updates

#### [MODIFY] [signup_role_screen.dart](file:///C:/Users/H P/StudioProjects/untitled/lib/log_in/signup_role_screen.dart)
- Update navigation from "ولي أمر" to point to `ParentSignupScreen`.

## Verification Plan

### Automated Tests
- Build test and verify compilation.

### Manual Verification
- Tap "ولي أمر" on `SignupRoleScreen` to open `ParentSignupScreen`.
- Step through Stage 1 -> Stage 2 -> Stage 3 dynamically within the same screen.
