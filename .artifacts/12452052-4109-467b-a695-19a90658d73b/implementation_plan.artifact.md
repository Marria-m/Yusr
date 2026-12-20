# Implementation Plan - Login Authentication & Blank Window Navigation

Implement functional login authentication for Specialist (password: `1111`) and Parent (password: `2222`), with validation and navigation to a blank dashboard window upon successful login.

## User Review Required

> [!IMPORTANT]
> - Replacing static text placeholders in `LoginScreen` and `ParentPinScreen` with interactive `TextField` inputs.
> - Adding authentication logic:
>   - Password `1111` (Specialist): Navigates to `BlankDashboardScreen`.
>   - Password `2222` (Parent): Navigates to `BlankDashboardScreen`.
>   - Invalid password: Shows a Snackbar error message.
> - Creating a new `BlankDashboardScreen` (a blank window with a back/logout button).

## Proposed Changes

### Login & Authentication Component
#### [MODIFY] [login_screen.dart](file:///C:/Users/H P/StudioProjects/untitled/lib/log_in/login_screen.dart)
- Convert email and password text placeholders to interactive `TextField` widgets with `TextEditingController`.
- Implement validation in `PrimaryActionButton` for login:
  - If password == `1111` or `2222`, navigate to `BlankDashboardScreen`.
  - Otherwise, display a snackbar error ("كلمة المرور غير صحيحة. استخدم 1111 للأخصائي أو 2222 لولي الأمر").

#### [MODIFY] [parent_pin_screen.dart](file:///C:/Users/H P/StudioProjects/untitled/lib/log_in/parent_pin_screen.dart)
- Convert the PIN display container into an interactive `TextField` (or pin input) supporting password `2222` (and `1111`).
- Validate input and navigate to `BlankDashboardScreen` on success.

#### [NEW] [blank_dashboard_screen.dart](file:///C:/Users/H P/StudioProjects/untitled/lib/log_in/blank_dashboard_screen.dart)
- Create a blank window screen (`BlankDashboardScreen`) with a clean app bar / title and a logout button to return to login.

## Verification Plan

### Automated Tests
- Run `flutter analyze` to ensure clean compilation and no lint errors.

### Manual Verification
- Test login with password `1111` in `LoginScreen` -> navigates to blank window.
- Test login with password `2222` in `LoginScreen` or `ParentPinScreen` -> navigates to blank window.
- Test invalid password -> shows error feedback.
