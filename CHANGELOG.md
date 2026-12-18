# Changelog

All notable changes to Smart DS Tutor are documented here.

## [4.1.0] — 2026-12-18

### Added
- **Smart Quiz Management System**, integrated with the existing
  Teacher/Student login (no second login):
  - Manual quiz builder (MCQ / True-False / short answer, explanations,
    per-question marks, reorder, draft/publish).
  - Excel/CSV import with downloadable templates, preview, validation
    errors and duplicate-import prevention.
  - PDF import with question/option extraction, answer-key detection,
    uncertain answers left unset for the teacher, and publishing blocked
    until the teacher confirms.
  - Combined assignment to entire classes and/or individual students with
    duplicate recipients automatically removed.
  - Configuration: duration, total/passing marks, start/deadline, attempts,
    random question/option ordering, scheduled publishing, result
    visibility, instructions.
  - Student Available/Upcoming/Active/Completed/Expired lists, timed
    player with navigation, mark-for-review and autosave.
  - Automatic evaluation (marks, percentage, pass/fail), manual grading,
    teacher analytics and audit log.

### Fixed
- Per-student identity records: quiz assignments, attempts and results are
  stored under each student's own identity with no fallback to another
  student's record.

### Notes
- This standalone edition stores quiz data in browser localStorage; there
  is no server database in this zip. Binary .xlsx files must be saved as
  CSV before import, and PDF import loads pdf.js from a CDN (internet
  needed once).

## [4.0.0] — 2026-12-18

### Added
- **Real-World Software Lab**: a premium application launcher with five fully
  functional, independent simulation applications, each with its own
  interface, sidebar, dashboard computed from live records, search/filter,
  create/edit/delete with confirmation, reports, demo reset, and a
  **DSA Insights** page with a runnable demo.
  1. **Hospital Management System** — patients, appointments, emergency
     priority queue with process-next, wards/beds, doctors, billing and
     receipts, reports.
  2. **Citizen Services & Registration** — NADRA-inspired educational
     simulation (not official) with synthetic records, application workflow,
     verification simulation, tracking and reports.
  3. **School Management System** — students, teachers, classes, attendance,
     examinations with grades/merit lists/report cards, fees and receipts.
  4. **Smart Traffic Management** — clickable road network, signal
     simulation, incidents, Dijkstra shortest-route finder with map
     highlighting, BFS/DFS demos, analytics.
  5. **Inventory & Business Management** — products, stock movements,
     low-stock alerts, suppliers, purchase orders, multi-item sales with
     invoices, expenses, profit & loss analytics.
- Standalone browser edition packaging: `run.bat` (Windows),
  `run.command` (macOS), `run.sh` (Linux), professional README, licence,
  notice, documentation, and GitHub Actions CI.

### Notes
- Existing DSA labs, login, assignments and teacher dashboard are unchanged.
- Demonstration data persists in browser localStorage in this edition.

## [3.1] — 2026-12-18
- Server edition hardening: first-run setup, PBKDF2 password hashing,
  server sessions, no hardcoded credentials.

## [3.0] — 2026-12-15
- Complete project edition: FastAPI backend, SQLite database,
  teacher/student system, assignments, activity and results.

## [2.x] — 2026-11/12
- AlgoVerse DSA learning lab: searching/sorting labs, race, complexity
  centre, 3D visualizers, quiz.

## [1.0] — 2026-12-14
- First Smart DS Tutor release.
