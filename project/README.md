# TRACE: Smart Missing Person Case Management

A college prototype with two portals, one for users and one for police, on one shared database.

| Part | Built with |
|---|---|
| Frontend | React, React Router, Vite |
| Backend | Node.js, Express |
| Database | SQLite (built into Node.js) |
| Map, charts, PDF | Leaflet + OpenStreetMap, Chart.js, PDFKit |

## Start it

You need **Node.js 22.13 or newer** (the LTS version from https://nodejs.org). Python is not needed.

**Windows:** extract the zip, then double-click `START-TRACE.bat`.

**VS Code terminal (any computer):**

    npm install
    npm start

Then open http://127.0.0.1:5000. Keep the terminal open.

## Two logins

| Portal | Address | Account |
|---|---|---|
| User | `/login` | Create your own |
| Police | `/police/login` | `police@trace.local` / `Police@123` |

Change the police password under More > My account.

## Commands

| Command | What it does |
|---|---|
| `npm start` | Runs the website |
| `npm run dev` | Runs it for editing. React changes show at once |
| `npm run build` | Makes the final React files in `dist/`. Run it after editing `client/` |
| `npm test` | Runs the automated tests |

## How it fits together

1. React shows the pages in the browser.
2. A form is sent to the Express API, for example `POST /api/user/reports`.
3. Express checks the login and the form, then saves to SQLite.
4. The police page asks `GET /api/police/inbox` and React shows the new report.

## Files

| File | Job |
|---|---|
| `server/index.js`, `server/app.js` | Start the server and join everything |
| `server/user.js` | User API: reports, clues, messages, evidence |
| `server/police.js` | Police API: inbox, cases, matching, replies |
| `server/shared.js` | API both sides use |
| `server/status.js` | Seen status (`markSeen`, `setStage`), timeline, notifications |
| `server/matching.js` | Clue score out of 100 (`score`) |
| `server/auth.js` | Passwords, login and access checks |
| `server/forms.js`, `server/uploads.js` | Form checks and safe file uploads |
| `server/db.js`, `server/schema.sql` | Database connection and tables |
| `client/src/main.jsx` | React start and page addresses |
| `client/src/pages/` | Public, user and police pages |
| `client/src/ui.jsx`, `maps.jsx`, `charts.jsx` | Reusable React pieces |

## Data

The database starts empty and is saved in `instance/trace.db`. To erase everything, stop the site and
delete the `instance` folder. To bring reports from the Python version, copy its `instance` folder here.

## Known limits

- The map background and address search need internet.
- Notifications appear inside the site only. No email or SMS.
- Hindi text will not show correctly in the PDF.
- This is for a demo on your own computer, not for public use.
