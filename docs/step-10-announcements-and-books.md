# Step 10: Announcements and Book Management

## What changed
- Updated `src/main/java/org/pamod/bookverse/controller/FrontController.java`:
  - Added `GET /announcements` (`showAnnouncements`) and librarian-only `POST /announcements/add` (`handleAddAnnouncement`) with validation and PRG redirect.
  - Added librarian-only `GET /manage-books` (`showManageBooks`), `POST /manage-books/add` (`handleAddBook`) with validation and PRG redirect, and `POST /manage-books/remove` (`handleRemoveBook`).
  - Existing `AuthFilter` already restricts `/manage-books*` and `/announcements/add` to `LIBRARIAN` (returning `403` to `MEMBER`).
- Created `src/main/webapp/WEB-INF/views/announcements.jsp`:
  - Shows announcements to all signed-in users with `<bv:statusBadge>`, and displays the **Post a New Announcement** form only when `sessionScope.currentUser.role == 'LIBRARIAN'`.
- Created `src/main/webapp/WEB-INF/views/manageBooks.jsp`:
  - Librarian form to add books (with `<datalist>` category suggestions, inline validation errors, and preserved typed values) plus a catalogue table with **Remove** POST forms.

## Verification & screenshots
- Build check: `mvn clean package` — succeeded (`Compiling 10 source files with javac [debug target 17]`), producing `target/BookVerse-1.0.war` containing `announcements.jsp`, `manageBooks.jsp`, and updated `FrontController.class`.
- Scriptlet check: no JSP scriptlets present in `src/main/webapp/`.
- GlassFish checks:
  1. Log in as `librarian` / `admin123`.
  2. Open **Announcements** -> post a new `IMPORTANT` announcement -> confirms it appears at the top.
  3. Open **Manage Books** -> add a new book (e.g. *Design Patterns*) and remove one book -> confirms flash banners and updated table.
  4. Log out and sign in as `amaya` / `member123`:
     - Confirm the new announcement appears on **Home** and **Announcements** (without the post form).
     - Confirm the added book appears and the removed book is gone in **Catalogue**.
     - Confirm `/BookVerse/app/manage-books` still shows **403 Access Denied**.
- Screenshots to save in `docs/screenshots/`:
  - `step-10-announcements-librarian.png` — Announcements page with post form and newly added notice.
  - `step-10-manage-books.png` — Librarian Manage Books page showing add form and catalogue table.
  - `step-10-member-sees-updates.png` — Member view showing librarian's new announcement/book visible.
