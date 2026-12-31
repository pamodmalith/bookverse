# Step 5: Front Controller and Login

## What changed
- Created `src/main/java/org/pamod/bookverse/filter/AuthFilter.java` (`@WebFilter("/app/*")`):
  - Allows public routes (`/`, `/login`, `/register`, `/logout`).
  - Redirects unauthenticated users to `/app/login?authRequired=1`.
  - Blocks `MEMBER` users from librarian routes (`/manage-books*`, `/announcements/add`) with HTTP `403`.
  - Sets `Cache-Control: no-cache, no-store, must-revalidate` headers on protected responses.
- Created `src/main/java/org/pamod/bookverse/controller/FrontController.java` (`@WebServlet("/app/*")`):
  - Routes `GET /`, `GET/POST /login`, `GET/POST /logout`, and `GET /home`.
  - Replaces any old session on login, saves `Member` under `sessionScope.currentUser`, and handles the `bookverseRememberUser` HTTP-only cookie (username only, 7 days).
  - Loads dashboard stats and recent announcements from `applicationScope.libraryService` for `home.jsp`.
- Created `src/main/webapp/WEB-INF/views/login.jsp`:
  - Uses shared layout (`header.jsp`/`footer.jsp`), shows friendly alerts (`authRequired`, `loggedOut`, invalid credentials), pre-fills username from `${cookie.bookverseRememberUser.value}`, and lists demo credentials.
- Created `src/main/webapp/WEB-INF/views/home.jsp`:
  - Role-aware dashboard displaying user name/role, 4 summary cards, quick links (showing `Manage Books` only to `LIBRARIAN`), and recent announcements.
- Updated `src/main/webapp/WEB-INF/web.xml`:
  - Added HTTP `403` mapping to `/WEB-INF/views/error.jsp`.
- Deleted `src/main/java/org/pamod/bookverse/controller/.gitkeep` and `src/main/java/org/pamod/bookverse/filter/.gitkeep`.

## Verification & screenshots
- Build check: `mvn clean package` — succeeded (`Compiling 9 source files with javac [debug target 17]`), producing `target/BookVerse-1.0.war` with `AuthFilter.class`, `FrontController.class`, `login.jsp`, and `home.jsp`.
- Scriptlet check: no JSP scriptlets present in `src/main/webapp/`.
- GlassFish checks:
  1. Open `/BookVerse/` -> forwards to `/app/login` and shows the login page.
  2. Open `/BookVerse/app/home` while logged out -> redirects to `/app/login?authRequired=1`.
  3. Log in as `amaya` / `member123` with "Remember my username" checked -> opens `home.jsp` (`MEMBER`).
  4. Visit `/BookVerse/app/manage-books` as `amaya` -> shows styled **403 Access Denied**.
  5. Log out -> redirects to `/app/login?loggedOut=1` with `amaya` pre-filled from the cookie.
  6. Log in as `librarian` / `admin123` -> `home.jsp` shows `LIBRARIAN` badge and `Manage Books` link.
- Screenshots to save in `docs/screenshots/`:
  - `step-05-login.png` — Login page (including redirected warning or remembered username).
  - `step-05-home-member.png` — Dashboard logged in as `amaya` (`MEMBER`).
  - `step-05-403-member.png` — Styled `403 Access Denied` when `amaya` visits `/app/manage-books`.
  - `step-05-home-librarian.png` — Dashboard logged in as `librarian` (`LIBRARIAN`).
