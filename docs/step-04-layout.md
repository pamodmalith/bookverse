# Step 4: Shared Layout and Error Page

## What changed
- Created `src/main/webapp/WEB-INF/views/header.jsp`:
  - Shared Bootstrap 5 CSS include (loaded once), page title driven by `param.pageTitle` with fallback to `initParam.libraryName`, and a responsive navbar that adapts to `sessionScope.currentUser` and role (`LIBRARIAN` sees `Manage Books`).
- Created `src/main/webapp/WEB-INF/views/footer.jsp`:
  - Closes `<main>`, displays the library name and tagline from `initParam`, and loads the Bootstrap 5 JS bundle once.
- Created `src/main/webapp/WEB-INF/views/error.jsp`:
  - Marked `isErrorPage="true"`, includes `header.jsp` and `footer.jsp` via `jsp:include` + `jsp:param`, and reads `jakarta.servlet.error.*` request attributes using EL bracket notation (`[]`) to display friendly 404/403/500 messages without stack traces.
- Created `src/main/webapp/index.jsp`:
  - Forwards requests to `/app/login` using `<jsp:forward>` with `<jsp:param name="from" value="welcome" />`.
- Updated `src/main/webapp/WEB-INF/web.xml`:
  - Mapped HTTP `404` and `500` error codes to `/WEB-INF/views/error.jsp`.
  - Updated the welcome-file comment now that `index.jsp` exists.
- Deleted `src/main/webapp/WEB-INF/views/.gitkeep` now that `views/` contains JSP files.

## Verification & screenshots
- Build check: `mvn clean package` — succeeded (`Compiling 7 source files with javac [debug target 17]`), producing `target/BookVerse-1.0.war` containing `index.jsp`, `WEB-INF/web.xml`, and `WEB-INF/views/{header,footer,error}.jsp`.
- Scriptlet check: no JSP scriptlets present in `src/main/webapp/`.
- GlassFish deploy check:
  - Open `http://localhost:8080/BookVerse/does-not-exist` -> renders styled 404 page with the shared navbar and footer.
  - Open `http://localhost:8080/BookVerse/` -> `index.jsp` forwards to `/app/login`, which also renders the styled 404 page until Step 5 creates `FrontController`.
- Screenshots to save in `docs/screenshots/`:
  - `step-04-error-404.png` — Browser showing the styled 404 error page with shared header, navbar, and footer.
  - `step-04-mobile-navbar.png` — Narrow/mobile browser view showing the collapsed Bootstrap navbar toggle (optional).
