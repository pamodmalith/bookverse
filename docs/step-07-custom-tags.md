# Step 7: Custom Tags

## What changed
- Created `src/main/java/org/pamod/bookverse/tag/StatusBadgeTag.java`:
  - Classic JSP tag handler extending `jakarta.servlet.jsp.tagext.TagSupport`.
  - Accepts `status`, writes a colour-coded Bootstrap `<span class="badge ...">` in `doStartTag()` (escaping HTML characters), returns `SKIP_BODY` because the tag has no body, and returns `EVAL_PAGE` in `doEndTag()`.
- Created `src/main/webapp/WEB-INF/bookverse.tld`:
  - Jakarta EE 3.1 tag library descriptor (`uri="https://bookverse.pamod.org/tags"`) declaring `<bv:statusBadge>` with `body-content=empty` and `rtexprvalue=true`.
- Created `src/main/webapp/WEB-INF/tags/bookCard.tag`:
  - Reusable JSP tag file accepting a `Book` bean attribute and an optional `actions` **fragment** attribute invoked via `<jsp:invoke fragment="actions" />`.
  - Reuses `<bv:statusBadge>` internally for each book's status badge.
- Updated `src/main/java/org/pamod/bookverse/controller/FrontController.java`:
  - Added `featuredBooks` (first 4 books, showing `AVAILABLE`, `BORROWED`, and `RESERVED` badges) in `showHome(...)`.
- Updated `src/main/webapp/WEB-INF/views/home.jsp`:
  - Replaced hardcoded role and priority badges with `<bv:statusBadge>`.
  - Added a **Featured Books** grid rendered with `<ui:bookCard>` and `<jsp:attribute name="actions">`.
- Deleted `src/main/java/org/pamod/bookverse/tag/.gitkeep`.

## Verification & screenshots
- Build check: `mvn clean package` — succeeded (`Compiling 10 source files with javac [debug target 17]`), producing `target/BookVerse-1.0.war` containing `StatusBadgeTag.class`, `WEB-INF/bookverse.tld`, `WEB-INF/tags/bookCard.tag`, and updated `home.jsp`.
- Scriptlet & TLD check: `bookverse.tld` is valid XML and no JSP scriptlets are present in `src/main/webapp/`.
- GlassFish check: log in at `/BookVerse/app/login` as `amaya` / `member123` -> verify `home.jsp` renders `<bv:statusBadge>` for role (`MEMBER`), announcement priorities (`IMPORTANT`, `NORMAL`), and book statuses (`AVAILABLE`, `BORROWED`, `RESERVED`), plus the 4 `<ui:bookCard>` cards with the injected `Browse` button from `<jsp:attribute>`.
- Screenshots to save in `docs/screenshots/`:
  - `step-07-home-custom-tags.png` — Home page showing `StatusBadgeTag` badges and the 4 `bookCard.tag` cards.
