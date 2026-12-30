# Step 3: Data and Service

## What changed
- Created `src/main/java/org/pamod/bookverse/service/DataStore.java`:
  - Holds in-memory `ArrayList` collections for books, members, reservations, and announcements, plus ID counters.
  - Seeds 10 books across 5 categories (`Programming`, `Fiction`, `Science`, `History`, `Self-Help`) with `AVAILABLE`, `RESERVED`, and `BORROWED` statuses; 3 users (`amaya`, `kasun`, `librarian`); 6 reservation/loan/history records; and 3 announcements.
- Created `src/main/java/org/pamod/bookverse/service/LibraryService.java`:
  - Provides synchronized methods for listing/searching/adding/removing books, authenticating/registering members, reserving/cancelling books, reading per-member reservations and history, and managing announcements.
- Created `src/main/java/org/pamod/bookverse/listener/AppStartupListener.java`:
  - Annotated with `@WebListener` and implements `jakarta.servlet.ServletContextListener`.
  - Runs once at deployment to create `DataStore` and `LibraryService`, store the service in `ServletContext` under `"libraryService"`, and log the loaded counts.

## Design choices
- Only standard JDK classes and `jakarta.servlet.*` APIs are used (no database, no extra libraries).
- All mutating and reading methods in `LibraryService` are `synchronized` because one instance is shared in application scope across concurrent requests.
- `AppStartupListener` reads `libraryName` from `web.xml` (`context-param`) so the log message uses the configured app name.

## Verification & screenshots
- Build check: `mvn clean package` — succeeded (`Compiling 7 source files with javac [debug target 17]`), producing `target/BookVerse-1.0.war` with `DataStore.class`, `LibraryService.class`, and `AppStartupListener.class` in `WEB-INF/classes/org/pamod/bookverse/`.
- GlassFish deploy check: deploy `target/BookVerse-1.0.war` and check `server.log` for:
  `[BookVerse Library] Sample data loaded once at startup: 10 books, 3 members, 6 reservations, 3 announcements.`
- Screenshots to save in `docs/screenshots/`:
  - `step-03-glassfish-log.png` — GlassFish server log showing the single startup message with loaded counts.
  - `step-03-project-structure.png` — IDE project tree showing `service/` and `listener/` packages alongside `model/`.
