# Step 1: Base Setup

## What changed
- Configured `src/main/webapp/WEB-INF/web.xml` (Jakarta EE 6.0 / Servlet 6.0 descriptor):
  - Added `context-param` entries: `libraryName` (`BookVerse Library`) and `libraryTagline` (`Campus Digital Library Portal`).
  - Set `session-timeout` to `30` minutes via `session-config`.
  - Configured `welcome-file-list` with `index.jsp` first and `test.jsp` as a temporary fallback until Step 4 replaces it.
  - Added `jsp-config` with `scripting-invalid` set to `true` and `UTF-8` page encoding for `*.jsp` to enforce MVC without Java scriptlets.
- Verified `AGENTS.md` and `PLAN.md` are present in the project root.
- Kept existing `.gitkeep` files because those folders have not been filled yet.

## Why it matters
- Disabling scriptlets at the container level guarantees that all JSP views rely on EL, JSTL, standard actions, and custom tags.
- Context parameters avoid hard-coding the library name across views and are available globally via `initParam` and `ServletContext`.
- Setting an explicit session timeout helps limit how long idle login sessions remain active on GlassFish.

## Verification & screenshots
- Build command: `mvn clean package` — succeeded, producing `target/BookVerse-1.0.war` (contains `WEB-INF/web.xml`, `test.jsp`, and `WEB-INF/lib/jakarta.servlet.jsp.jstl-3.0.1.jar`).
- GlassFish deploy check: deploy `target/BookVerse-1.0.war`, then open `http://localhost:8080/BookVerse/` (or `/BookVerse/test.jsp`) and confirm the JSTL verification page renders with no scriptlet errors.
- Screenshots to save in `docs/screenshots/`:
  - `step-01-test-jsp.png` — Browser showing `test.jsp` running on GlassFish with `scripting-invalid=true`.
  - `step-01-glassfish-deploy.png` — GlassFish admin console or deploy output confirming `BookVerse-1.0.war` is deployed.
