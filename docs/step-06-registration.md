# Step 6: Member Registration

## What changed
- Updated `src/main/java/org/pamod/bookverse/controller/FrontController.java`:
  - Added `GET /register` (forwards to `register.jsp`) and `POST /register` (`handleRegister`).
  - Validates `fullName`, `email`, `username` (format + uniqueness), `phone`, `password`, and `confirmPassword` server-side using a `LinkedHashMap<String, String>` of field errors.
  - On invalid input, preserves non-sensitive typed values in `formValues` and forwards back to `register.jsp`.
  - On valid input, saves the new `Member` via `LibraryService.registerMember(...)` (always forcing `MEMBER` role) and forwards to `registerConfirm.jsp` so `jsp:setProperty property="*"` can read the request parameters.
- Created `src/main/webapp/WEB-INF/views/register.jsp`:
  - Shared-layout registration form with `novalidate` so server-side validation messages can be tested consistently, Bootstrap `is-invalid` / `invalid-feedback` styling, and preserved field values (passwords are never echoed back).
- Created `src/main/webapp/WEB-INF/views/registerConfirm.jsp`:
  - Demonstrates `<jsp:useBean>`, `<jsp:setProperty name="newMember" property="*" />`, `<jsp:setProperty name="newMember" property="role" value="MEMBER" />`, and `<jsp:getProperty>` to render the confirmation summary (without exposing the password).

## Verification & screenshots
- Build check: `mvn clean package` — succeeded (`Compiling 9 source files with javac [debug target 17]`), producing `target/BookVerse-1.0.war` with `register.jsp`, `registerConfirm.jsp`, and updated `FrontController.class`.
- Scriptlet check: no JSP scriptlets present in `src/main/webapp/`.
- GlassFish checks:
  1. Open `/BookVerse/app/register` -> renders the registration form.
  2. Submit blank or invalid fields (bad email, duplicate username `amaya`, mismatched passwords) -> shows friendly red messages and keeps non-password typed values.
  3. Submit valid details -> forwards to `registerConfirm.jsp` displaying the summary populated via `jsp:useBean` / `jsp:setProperty` / `jsp:getProperty`.
  4. Sign in at `/app/login` with the new username and password -> logs into `home.jsp` as `MEMBER`.
- Screenshots to save in `docs/screenshots/`:
  - `step-06-register-errors.png` — Registration form showing validation errors with typed values preserved.
  - `step-06-register-confirm.png` — Confirmation page showing the newly created member details.
