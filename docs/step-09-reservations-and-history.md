# Step 9: Reservations and Reading History

## What changed
- Updated `src/main/java/org/pamod/bookverse/controller/FrontController.java`:
  - Added `GET /reservations` (`showReservations`) and `GET /history` (`showHistory`), scoped strictly to `currentUser.getId()`.
  - Added `POST /reservations/create` (`handleReserveBook`) and `POST /reservations/cancel` (`handleCancelReservation`) using Post-Redirect-Get so refreshes never repeat actions.
  - Updated `showBookDetails` to pass `alreadyHeld` so the UI prevents duplicate reservations for the same member.
- Updated `src/main/webapp/WEB-INF/views/bookDetails.jsp`:
  - Added state-aware reservation controls (`Reserve This Book` POST form when available and not held; disabled `Currently Unavailable` button when no copies remain; `View My Reservations` when already held) and error banner for failed POST attempts.
- Created `src/main/webapp/WEB-INF/views/reservations.jsp`:
  - Lists only the signed-in member's `RESERVED` and `BORROWED` records with `<bv:statusBadge>`, flash banners, book links via `<c:url>`, and a **Cancel** POST form for `RESERVED` rows only.
- Created `src/main/webapp/WEB-INF/views/history.jsp`:
  - Lists only the signed-in member's `RETURNED` and `CANCELLED` records with `<bv:statusBadge>` and book links.

## Verification & screenshots
- Build check: `mvn clean package` — succeeded (`Compiling 10 source files with javac [debug target 17]`), producing `target/BookVerse-1.0.war` containing `reservations.jsp`, `history.jsp`, updated `bookDetails.jsp`, and updated `FrontController.class`.
- Scriptlet check: no JSP scriptlets present in `src/main/webapp/`.
- GlassFish checks:
  1. Log in as `amaya` / `member123` -> open **Reservations** (sees only Amaya's *The Pragmatic Programmer* `RESERVED` and *Effective Java* `BORROWED`).
  2. Open **History** -> sees only Amaya's *Dune* `RETURNED` and *1984* `CANCELLED`.
  3. Open *The Selfish Gene* (`RESERVED`, 0 available) -> button is disabled (**Currently Unavailable**).
  4. Open *Clean Code* (`AVAILABLE`) -> click **Reserve This Book** -> redirects to `/app/reservations?reserved=1` and reduces *Clean Code* available copies by 1.
  5. Click **Cancel** on *Clean Code* -> redirects to `/app/reservations?cancelled=1`, restores *Clean Code* copy count, and moves the record to **History** as `CANCELLED`.
  6. Log in as `kasun` / `member123` -> confirm Kasun sees only Kasun's own records (*The Selfish Gene*, *Sapiens*).
- Screenshots to save in `docs/screenshots/`:
  - `step-09-reservations.png` — Active reservations & borrowing records for `amaya`.
  - `step-09-history.png` — Reading history table showing `RETURNED` and `CANCELLED` records.
  - `step-09-book-unavailable.png` — Book details page showing disabled button for an unavailable book.
