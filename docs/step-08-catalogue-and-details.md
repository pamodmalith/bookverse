# Step 8: Catalogue and Book Details

## What changed
- Updated `src/main/java/org/pamod/bookverse/controller/FrontController.java`:
  - Added `GET /catalogue` (`showCatalogue`) reading search query `q` and multi-value checkbox parameter `category` via `getParameterValues`, passing `books`, `categories`, `selectedCategoryMap`, and result counts.
  - Added `GET /book` (`showBookDetails`) parsing `id`, returning HTTP `404` on invalid/missing IDs, and forwarding valid requests to `bookDetails.jsp`.
- Created `src/main/webapp/WEB-INF/views/catalogue.jsp`:
  - Search input + dynamic category checkboxes (re-checked via `${requestScope.selectedCategoryMap[cat]}`), active filter summary iterating `${paramValues.category}`, empty-state handling, and book grid built with `<ui:bookCard>` (which uses `<bv:statusBadge>`) + `<jsp:attribute name="actions">` + `<c:url>`/`<c:param>`.
- Created `src/main/webapp/WEB-INF/views/bookDetails.jsp`:
  - Breadcrumb navigation, `<bv:statusBadge>`, full metadata demonstrating both EL `.` and `[]` operators, and availability message via `<c:choose>`.
- Updated `src/main/webapp/WEB-INF/views/home.jsp`:
  - Changed the Featured Books card button to link directly to `/app/book?id=${book.id}` via `<c:url>` + `<c:param>`.

## Verification & screenshots
- Build check: `mvn clean package` — succeeded (`Compiling 10 source files with javac [debug target 17]`), producing `target/BookVerse-1.0.war` containing `catalogue.jsp`, `bookDetails.jsp`, updated `home.jsp`, and updated `FrontController.class`.
- Scriptlet check: no JSP scriptlets present in `src/main/webapp/`.
- GlassFish checks:
  1. Log in as `amaya` / `member123` and open `/BookVerse/app/catalogue` -> shows all 10 books.
  2. Search `java` -> matches *Effective Java*.
  3. Check `Fiction` and `Science` checkboxes and submit -> shows only Fiction & Science books, keeps checkboxes ticked, and displays active filter badges from `paramValues.category`.
  4. Click **View Details** on a book -> opens `/app/book?id=...` showing full metadata and availability alert.
  5. Visit `/app/book?id=999` or `/app/book?id=abc` -> shows styled **404 Page Not Found**.
- Screenshots to save in `docs/screenshots/`:
  - `step-08-catalogue-filtered.png` — Catalogue filtered by search and/or category checkboxes.
  - `step-08-book-details.png` — Book details view showing full metadata and status badge.
