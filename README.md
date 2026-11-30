# Thapar Auto

Campus e-rickshaw booking and seat pooling for Thapar Institute of Engineering and Technology, Patiala. Students book a shared seat (Rs 10) or a whole auto (Rs 40) between six campus stops. The server pools riders into autos already heading their way and dispatches idle autos from a fair first-in-first-out queue. Drivers ("Captains") go online, start rides with the rider's OTP, complete trips and track earnings.

**Course:** UCS553 Enterprise Web Application · **Team:** Trijal (1024030784), Arpita (1024030778), Tushit (1024031079) · **Guide:** [Guide Name]

- **Live site:** https://tushkum.github.io/thapar-auto/ (web app at `/app/`, demo accounts, no password)
- **API:** https://thapar-auto.onrender.com/api/health (Render free tier; the first request after it sleeps takes about a minute)

## Repository layout

| Path | What it is |
|---|---|
| [`app/`](app) | Flutter client for Android and the web |
| [`backend/`](backend) | Spring Boot 3.3 API (Java 17, Spring Security, JPA, Flyway, MySQL/H2) |
| [`code/e-rickshaw/`](code/e-rickshaw) | Firebase-based E-Rickshaw app (Week 5), adapted for Thapar from [Sparsh752/E-Rickshaw](https://github.com/Sparsh752/E-Rickshaw); see its README for credit |
| [`prototype-backend/`](prototype-backend) | The September Node.js + Express + SQLite prototype server, kept for the record |
| [`docs/proposal/`](docs/proposal) | Proposal report and slides (LaTeX + PDF) |
| [`docs/prototype/`](docs/prototype) | Prototype report and slides (LaTeX + PDF); `archive/` holds the original prototype report |
| [`docs/final/`](docs/final) | Final report and slides (LaTeX + PDF) |
| [`docs/uml/`](docs/uml) | 8 UML diagrams, one folder each (PlantUML source, PNG, SVG) |
| [`docs/gantt/`](docs/gantt) | Gantt chart, Aug–Nov 2026 |
| [`docs/test-cases/`](docs/test-cases) | 29 test cases in the course template, plus the script that runs them |
| [`docs/screenshots/`](docs/screenshots) | App screenshots used in the reports |
| [`journals/`](journals) | Weekly journals for Trijal, Arpita and Tushit |
| [`site/`](site) | GitHub Pages landing page |
| [`Dockerfile`](Dockerfile), [`render.yaml`](render.yaml), [`backend/Dockerfile`](backend/Dockerfile) | API deployment (root Dockerfile for a Render service created from the repo root; Blueprint uses `backend/`) |
| [`.github/workflows/`](.github/workflows) | CI tests and Pages deployment |

## Run it locally

Backend (demo mode with seeded students and drivers, in-memory H2), on http://localhost:8080:

```bash
cd backend && ./gradlew bootRun
```

Web app, on http://localhost:8765:

```bash
cd app && flutter build web --release && python3 -m http.server 8765 -d build/web
```

Android APK pointing at your laptop's backend:

```bash
cd app && flutter build apk --release --dart-define=API_ORIGIN=http://<laptop-ip>:8080
```

Use the `mysql` Spring profile with `DB_HOST`, `DB_NAME`, `DB_USER` and `DB_PASSWORD` for a real MySQL database, and set `DEMO_MODE=false` to require real sign-in.

## Tests

```bash
cd backend && ./gradlew test          # 39 JUnit tests
cd app && flutter test                # 10 Flutter tests
python3 docs/test-cases/run_api_tests.py http://localhost:8080   # 23 API test cases (fresh backend)
```

## Deploy

1. **API on Render:** New → Blueprint → choose this repository. Render reads `render.yaml`, builds `backend/Dockerfile` and starts the service `thapar-auto-api`. Alternatively, a plain Web Service from the repo root builds the root `Dockerfile` (that is how the live service `thapar-auto` runs). If Render gives it a different URL, set a repository variable `API_ORIGIN` to that URL and re-run the Pages workflow.
2. **Web app and site:** every push to `main` runs `.github/workflows/pages.yml`, which builds the Flutter web app against the API and publishes it with the docs to GitHub Pages.

The free Render instance sleeps after 15 minutes idle. The first request then takes up to a minute, and the in-memory demo data resets.

## Documents

Rebuild every PDF with [Tectonic](https://tectonic-typesetting.github.io):

```bash
docs/build-pdfs.sh
```

Each `docs/<stage>/` folder is self-contained, so it can also be uploaded to Overleaf and compiled with XeLaTeX. Re-render a UML diagram with `java -jar plantuml.jar -tpng -tsvg <file>.puml`.
