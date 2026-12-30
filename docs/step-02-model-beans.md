# Step 2: Model Beans

## What changed
- Created four `Serializable` JavaBeans in `src/main/java/org/pamod/bookverse/model/`:
  - `Book` — catalogue item details (`id`, `title`, `author`, `category`, `isbn`, `publicationYear`, `description`, `status`, `totalCopies`, `availableCopies`).
  - `Member` — portal user account (`id`, `fullName`, `email`, `username`, `password`, `role`, `phone`, `joinedDate`).
  - `Reservation` — reservation, loan, cancellation, or reading history record (`id`, `memberId`, `memberName`, `bookId`, `bookTitle`, `status`, `reservedDate`, `dueDate`, `returnedDate`).
  - `Announcement` — librarian notice (`id`, `title`, `message`, `postedBy`, `postedDate`, `priority`).
- Removed `src/main/java/org/pamod/bookverse/model/.gitkeep` now that the package contains source files.

## Design choices
- Each bean implements `Serializable` with `serialVersionUID = 1L`, keeps fields `private`, provides a public no-arg constructor, and exposes standard getters and setters.
- Convenience all-args constructors are included for populating sample data in Step 3 without breaking JavaBean compliance.
- Dates use ISO `String` values (`yyyy-MM-dd`) and simple `int`/`String` types so `jsp:setProperty property="*"` and EL work directly with no extra libraries.

## Verification & screenshots
- Build check: `mvn clean package` — succeeded (`Compiling 4 source files with javac [debug target 17]`), producing `target/BookVerse-1.0.war` with `Book.class`, `Member.class`, `Reservation.class`, and `Announcement.class` inside `WEB-INF/classes/org/pamod/bookverse/model/`.
- There are no new UI pages in Step 2; screenshots for the report can show the project structure and Maven build output:
  - `docs/screenshots/step-02-model-structure.png` — IDE project tree showing the four beans under `org.pamod.bookverse.model`.
  - `docs/screenshots/step-02-maven-build.png` — Terminal/IDE output showing `BUILD SUCCESS` and compiled `.class` files.
