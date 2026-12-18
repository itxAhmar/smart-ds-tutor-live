# Smart DS Tutor — Real-World Software Lab & Smart Quiz

**Version 4.1.0** · A professional Data Structures & Algorithms learning platform with five fully functional real-world software simulations and a complete Smart Quiz Management System.

Smart DS Tutor helps students learn DSA by *using* it: visualise algorithms step by step, race them against each other, and then open five realistic mini-enterprise applications — a hospital, a citizen services office, a school, a traffic control room, and a small business — where queues, hash maps, graphs, heaps and shortest-path algorithms do real work on real (demonstration) records.

> Built with AI assistance (vibe coding), then reviewed, tested and refined by the author.

---

## Features

### DSA Learning Platform
- Gate-style Teacher / Student login (demonstration login, see *Data & Privacy* below)
- Searching Lab (Linear, Binary) and Sorting Lab (Bubble, Selection, Insertion, Merge, Quick)
- Algorithm Race with custom datasets and time/space complexity graphs
- Data Lab datasets that connect into the labs and games
- 3D visualizers, Coding Playground, Quiz & Challenges
- Assignments, teacher VIP Dashboard with student activity, downloadable results report
- About the developer

### Real-World Software Lab
A premium application launcher with five independent applications. Each one has its own interface, sidebar, dashboard computed from its stored records, search and filtering, create/edit/delete with confirmation, reports, and a **DSA Insights** page explaining the data structures actually used, with a runnable demo.

1. **Hospital Management System** — patients, appointments, emergency priority queue with process-next, wards/beds, doctors & duty schedules, billing, payments and receipts, reports.
2. **Citizen Services & Registration** — synthetic citizen registration, service applications with review workflow, verification simulation with duplicate checks, application tracking, reports. *(Simulation only — not official NADRA software.)*
3. **School Management System** — students, teachers, classes/sections/subjects, attendance, examinations with automatic grades and merit lists, report cards, fee management and receipts.
4. **Smart Traffic Management** — clickable road/intersection network, signal simulation and timing, incidents, Dijkstra shortest-route finder highlighted on the network, BFS/DFS demos, analytics. *(Simulated data.)*
5. **Inventory & Business Management** — products, stock movements and low-stock alerts, suppliers, purchase orders, multi-item sales with invoices, expenses, profit & loss analytics.

Full per-application detail: [docs/REAL_WORLD_LAB.md](docs/REAL_WORLD_LAB.md)

### Smart Quiz Management System
A complete teacher/student quiz system integrated with the existing Teacher/Student login — no second login.

- **Teacher creation, three ways:** manual quiz builder (MCQ / True-False / short answer, explanations, per-question marks, reorder, draft or publish); **Excel/CSV import** with downloadable templates, preview, validation errors and duplicate-import prevention; **PDF import** that extracts questions/options, detects answer keys when present, leaves uncertain answers unset for the teacher to set, and blocks publishing until the teacher confirms.
- **Combined assignment:** assign to entire classes and/or individual students (search by name or roll number, across classes) in one assignment, with duplicate recipients automatically removed.
- **Configuration:** duration, total/passing marks, start time, deadline, attempts, random question/option ordering, scheduled publishing, result visibility, student instructions.
- **Student player:** Available / Upcoming / Active / Completed / Expired lists, countdown timer, question navigation, mark-for-review, autosave, submit confirmation, deadline and attempt-limit enforcement.
- **Automatic evaluation** with marks, percentage and pass/fail; manual grading where needed; correct answers are not exposed before permitted result release.
- **Teacher analytics:** assigned/submitted/pending/overdue counts, individual and class-wise performance, average/highest/lowest score, pass/fail statistics, quiz-wise reports, per-student result inspection and an audit log. Each student's records are kept under their own identity.

Full workflow and limits: [docs/SMART_QUIZ.md](docs/SMART_QUIZ.md)

---

## Setup & Run

This zip is the **standalone browser edition**: the whole application is one self-contained `index.html`. No installation, no build step, no server required.

**Internet note:** the application itself runs locally, but three resources load from the internet — the Three.js library for the 3D visualizers and the pdf.js library used by Smart Quiz PDF import (both from `cdnjs.cloudflare.com`), plus Google Fonts (`fonts.googleapis.com`). Without internet, everything else still works; the 3D views show a "check your connection" message, fonts fall back to system fonts, and PDF import needs internet once to load pdf.js (manual and CSV/Excel-template quiz creation work offline).

### Windows
1. Unzip `Smart_DS_Tutor_v4.1_Smart_Quiz.zip` anywhere (for example, your Desktop).
2. Open the `Smart_DS_Tutor` folder.
3. Double-click **`run.bat`** — Smart DS Tutor opens in your default browser.

Manual method: simply double-click `index.html`. If your browser restricts local files, open a terminal in the folder and run `python -m http.server 8000`, then visit `http://localhost:8000`.

### Apple macOS
1. Unzip `Smart_DS_Tutor_v4.1_Smart_Quiz.zip` anywhere (for example, your Desktop).
2. Open the `Smart_DS_Tutor` folder.
3. Double-click **`run.command`** — Smart DS Tutor opens in your default browser. If macOS blocks it the first time, right-click `run.command`, choose **Open**, and confirm.

Manual method: double-click `index.html`, or in Terminal run `python3 -m http.server 8000` inside the folder and visit `http://localhost:8000`.

### Linux
1. Unzip `Smart_DS_Tutor_v4.1_Smart_Quiz.zip` anywhere (for example, your home folder).
2. Open the `Smart_DS_Tutor` folder.
3. Run **`./run.sh`** from a terminal, or double-click it if your file manager allows executing scripts — Smart DS Tutor opens in your default browser.

Manual method: open `index.html` in your browser, or run `python3 -m http.server 8000` inside the folder and visit `http://localhost:8000`.

---

## Upload to GitHub & Publish with GitHub Pages

This package is GitHub-ready: the contents of the `Smart_DS_Tutor` folder are
the repository root (`index.html` at the top level, plus `README.md`,
`.gitignore`, `LICENSE`, `NOTICE`, `VERSION`, `CHANGELOG.md`, the three
launchers, `docs/`, and a GitHub Actions workflow in `.github/workflows/`).

1. On GitHub, create a new repository (for example `smart-ds-tutor`).
2. Upload **the contents of the `Smart_DS_Tutor` folder** as the repository
   root — `index.html` must sit at the top level of the repo, not inside a
   subfolder. You can drag-and-drop the files in GitHub's web upload, or use
   git:
   ```bash
   cd Smart_DS_Tutor
   git init
   git add .
   git commit -m "Smart DS Tutor v4.1.0 - Real-World Software Lab + Smart Quiz"
   git branch -M main
   git remote add origin https://github.com/itxAhmar/smart-ds-tutor.git
   git push -u origin main
   ```
3. The included CI workflow (`.github/workflows/ci.yml`) runs automatically
   on Ubuntu, Windows and macOS and verifies the package files, all five
   Real-World Lab applications and the Smart Quiz system are present.
4. To publish a live website: in the repository, open **Settings → Pages**,
   set the source to **Deploy from a branch**, branch **`main`**, folder
   **`/ (root)`**, and save. Your site will be live at
   `https://itxahmar.github.io/smart-ds-tutor/` after a minute or two.

---

## Data & Privacy

- This standalone edition stores demonstration data in your **browser's localStorage**. Records you create, edit or delete persist in that browser until you reset them or clear site data. There is no server and no database file in this zip.
- All seed records (patients, citizens, students, suppliers, phone numbers, amounts) are **synthetic demonstration data**. No real private records are included.
- The Teacher/Student login in this edition is a **demonstration login**: it accepts any non-empty password and contains no stored credentials. Do not reuse a real password here. (The separate server edition of Smart DS Tutor has real hashed-password authentication.)
- Each Real-World Lab application has a **demo reset** option that restores its original seed data.
- **Citizen Services is an educational simulation inspired by government service portals. It is not official NADRA software**, does not access any government database, and its "verification" results are simulated.
- The Hospital app provides **no medical diagnosis or treatment advice**. Smart Traffic data is **simulated**, not live traffic information.

## Project Structure

```
Smart_DS_Tutor/
├── index.html              The complete application (self-contained)
├── run.bat                 Windows launcher
├── run.command             macOS launcher
├── run.sh                  Linux launcher
├── README.md               This file
├── CHANGELOG.md            Version history
├── VERSION                 4.1.0
├── LICENSE                 MIT licence
├── NOTICE                  Attribution & simulation disclaimers
├── docs/
│   ├── REAL_WORLD_LAB.md   Per-application modules & DSA notes
│   └── SMART_QUIZ.md       Smart Quiz workflows & honest limits
└── .github/workflows/
    └── ci.yml              GitHub Actions package check (Ubuntu/Windows/macOS)
```

## Author

**Muhammad Ahmar** — BS Artificial Intelligence, University of Layyah
GitHub: [github.com/itxAhmar](https://github.com/itxAhmar)

## Licence

MIT — see [LICENSE](LICENSE). Attribution and simulation disclaimers: [NOTICE](NOTICE).

## Version History

- **4.1.0** — Smart Quiz Management System: manual/CSV-Excel/PDF quiz creation, combined class+individual assignment, timed student player with autosave, auto-evaluation, teacher analytics and audit log.
- **4.0.0** — Real-World Software Lab: five functional simulation applications with DSA Insights.
- **3.1** — Server edition hardening: first-run setup, PBKDF2 password hashing, server sessions.
- **3.0** — Complete project: FastAPI backend, SQLite database, teacher/student system, assignments.
- **2.x** — AlgoVerse DSA learning lab foundations.
- **1.0** — First Smart DS Tutor release.

See [CHANGELOG.md](CHANGELOG.md) for details.
