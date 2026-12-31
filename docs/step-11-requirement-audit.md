# Step 11: Requirement Audit and Request Info Page

## What changed
- Updated `src/main/java/org/pamod/bookverse/controller/FrontController.java`:
  - Added `GET /request-info` (`showRequestInfo`) setting request-scoped demo attributes and forwarding to `requestInfo.jsp`.
- Created `src/main/webapp/WEB-INF/views/requestInfo.jsp`:
  - Displays all 11 EL implicit objects: `pageScope`, `requestScope`, `sessionScope`, `applicationScope`, `param`, `paramValues`, `header`, `headerValues`, `cookie`, `initParam`, and `pageContext`.
  - Uses both `.` and `[]` EL operators and includes a **Load Sample Query Params** button (`?sample=BookVerse&tag=jsp&tag=el`).
- Updated `PLAN.md`:
  - Ticked every item in the requirement checklist with the exact file name(s) that satisfy it.

## Verification & screenshots
- Build check: `mvn clean package` — succeeded (`Compiling 10 source files with javac [debug target 17]`), producing `target/BookVerse-1.0.war` containing `requestInfo.jsp` and updated `FrontController.class`.
- Scriptlet check: no JSP scriptlets present in `src/main/webapp/`.
- GlassFish checks:
  1. Log in as `amaya` / `member123` (or `librarian`).
  2. Click **Request Info** in the navbar (`/BookVerse/app/request-info`).
  3. Click **Load Sample Query Params** -> confirm `param.sample` shows `BookVerse` and `paramValues['tag']` shows `jsp` and `el`.
  4. Verify all four scopes, `initParam`, `pageContext`, `cookie`, `header`, and `headerValues` display real runtime values.
- Screenshots to save in `docs/screenshots/`:
  - `step-11-request-info-top.png` — Scopes, `initParam`, `pageContext`, `param`/`paramValues`, and `cookie`.
  - `step-11-request-info-headers.png` — `header` and `headerValues` table.
