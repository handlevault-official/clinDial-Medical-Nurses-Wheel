# ClinDial · Medical & Nursing Wheel

![ClinDial · Medical & Nursing Wheel](./assets/clindial-banner.svg)

A zero-dependency, browser-first nursing and clinical pacing suite built with HTML, CSS, and vanilla JavaScript, plus a lightweight Express static server for hosted previews.

**Live Demo:** [https://handlevault-official.github.io/clinDial-Medical-Nurses-Wheel/](https://handlevault-official.github.io/clinDial-Medical-Nurses-Wheel/)  
**Repository:** [https://github.com/handlevault-official/clinDial-Medical-Nurses-Wheel](https://github.com/handlevault-official/clinDial-Medical-Nurses-Wheel)


## What's Included

This repository ships two self-contained clinical tools:

1. **`index.html` — ClinDial · Medical & Nursing Wheel (10 Dials)**
   A tactile double-wheel clinical pacing instrument with 7 surface themes, Web Audio soft-click feedback, safety buffer shifting, copyable SBAR/handoff briefs, and persistent `localStorage` dial history logs.
2. **`history.html` — Nurse Dial Magic Wheel (Bedside & Vitals Suite)**
   A pastel nursing study and bedside tracking suite with 8 interactive magic wheels, an analog/digital nurse fob watch & stopwatch, a `15s` / `30s` / `60s` vital signs tap counter, shift IV & medication records with low/due alerts (`⚠️`), and an editable Bedroom / Private Room vitals log.

---

## Features

### 1. ClinDial · 10 Clinical Dials (`index.html`)
- **Double-Wheel Precision Assembly**: Outer rotating clinical workflow ring + inner rotating safety buffer & checkpoint ring, controllable via touch/mouse drag, keyboard arrows, step buttons, or direct time/date input.
- **7 Clinical Surface Themes**: `Scrub Teal`, `Clinical Blue`, `Sterile Slate`, `Triage Amber`, `Ward Indigo`, `Vital Emerald`, and `Cardio Rose`.
- **10 Specialized Dials**:
  1. **01 IV & Drip** — IV bag start/prime, mid-infusion rate check, 30m low-bag warning, and flush/change window (`Standard 8h Bag` / `Critical 4h Titration`).
  2. **02 Med Pass** — Pre-dose vitals, `±30m` administration window, peak check, and trough draw (`Q6H/Q8H Scheduled` / `STAT / Antibiotic Window`).
  3. **03 Post-Op PACU** — Phase I Q15m vitals, airway & pain re-eval, voiding/ambulation, and transfer gates (`General Anesthesia` / `Local / Sedation`).
  4. **04 Sepsis Bundle** — Time-zero cultures & lactate, broad-spectrum antibiotics, `30 mL/kg` bolus, and repeat lactate/MAP gates (`Hour-1 Bundle` / `3-Hour Reassessment`).
  5. **05 Stroke & Code** — Last Known Well (LKW) to Door-to-CT, BP control, thrombolysis/thrombectomy windows, and post-lytic neuro checks (`IV Thrombolysis 4.5h` / `Thrombectomy 24h`).
  6. **06 Shift Handoff** — I&O tally, pending lab sweep, SBAR draft, and bedside endorsement timing (`12-Hour Ward Shift` / `8-Hour ICU/ER Shift`).
  7. **07 Wound & Line** — Insertion/dressing baseline, mid-cycle site inspection, prep, and scheduled change dates (`Central Line / PICC 7d` / `Surgical / Pressure Wound 3d`).
  8. **08 Prenatal & OB** — LMP dating across 1st-trimester labs, 20w anatomy scan, 28w GCT/Rhogam, and term delivery (`Standard 40w Term` / `High-Risk 37w Plan`).
  9. **09 Lab & Culture** — Specimen collection receipt, 48h preliminary sensitivity, antimicrobial de-escalation gate, and final sign-off (`Blood/Urine Culture 5d` / `Pathology/Biopsy 10d`).
  10. **10 Discharge Plan** — Med reconciliation, patient/family teaching, DME/home health confirmation, and 48h post-discharge follow-up (`Standard Inpatient` / `Complex / Home Care`).
- **SBAR / Handoff Brief & Clinical Dial History Log**: Copy formatted handoff summaries with one click, tag entries by Bed/Patient, and restore any logged snapshot back onto the dial.

### 2. Nurse Dial Magic Wheel (`history.html`)
- **8 Interactive Magic Wheels**: `IV Start/End & gtt`, `IV gtt/min & Rate`, `Med Calc Wheel` (`Desired ÷ Have × Volume` & `mg/kg`), `Blood Transfusion IV`, `Pain & Nursing Mgmt`, `OB/GYN Wheel`, `SBAR & ABG`, and `Log History Wheel`.
- **Top Quick Check Bar**: Filter recent entries (`All Logs`, `Bedroom`, `Priv. Room`, `Shift IV`, `Shift Meds`) from the top card without scrolling.
- **Nurse Watch & Vital Signs Tap Counter**: Live analog/digital fob watch, lap stopwatch, and `15s (×4)` / `30s (×2)` / `60s (×1)` tap estimator for `PR`, `RR`, and `FHR`.
- **Shift History & Editable Vitals Log**: Track IV bags (`≤ 100 mL` low-bag alerts), medication rounds (`Due Soon` / `1 dose left` alerts), and editable Bedroom & Private Room vitals stored in `localStorage`.

---

## Quick Start

### Option 1: Open directly in your browser
Double-click `index.html` (or `history.html`), or run the launcher script:

```bash
chmod +x run.sh
./run.sh            # Opens index.html (ClinDial 10-Dial Wheel)
./run.sh --history  # Opens history.html (Nurse Dial Magic Wheel & Vitals Log)
```

### Option 2: Run with Node.js / Express (Port 3000)

```bash
npm install
npm start
```

Or using the helper script:

```bash
./run.sh --serve
```

Then open:
- **ClinDial (10 Dials):** `http://localhost:3000/`
- **Bedside & Vitals History Suite:** `http://localhost:3000/history.html`

---

## Project Structure

```text
.
├── index.html      # ClinDial · Medical & Nursing Wheel (10 Dials)
├── history.html    # Nurse Dial Magic Wheel + Watch + Vitals & Shift Logs
├── server.js       # Lightweight Express static server (port 3000)
├── package.json    # npm scripts and Express dependency
├── run.sh          # Bash launcher for browser or Node.js server
├── .gitignore      # Git ignore rules for Node.js, lockfiles, env, OS artifacts
├── README.md       # Project documentation
└── LICENSE         # MIT License
```

---

## Study & Safety Disclaimer

This tool is intended for personal study and bedside workflow organization only. Always verify blood transfusion protocols, IV drip rates, medication calculations, pain assessments, vital signs, clinical orders, and patient care against official references, institutional policies, and required independent double-checks.

## License

MIT License — see [LICENSE](./LICENSE).
