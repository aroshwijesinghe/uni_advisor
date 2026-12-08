# University Admission Advisor

**A Prolog expert system with a Python Tkinter GUI that checks which Sri Lankan university degrees an A/L student can enter, using stream, Z-score, and district.**

By [Arosh Wijesinghe](https://github.com/aroshwijesinghe).

![SWI-Prolog](https://img.shields.io/badge/Prolog-SWI--Prolog-74283c)
![Python](https://img.shields.io/badge/Python-3.x-3776AB?logo=python&logoColor=white)
![Tkinter](https://img.shields.io/badge/GUI-Tkinter-3776AB)
![pyswip](https://img.shields.io/badge/bridge-pyswip-1f6feb)
![License](https://img.shields.io/badge/License-MIT-green)

## What it does

After the G.C.E. Advanced Level examination, admission to Sri Lankan state universities depends on three things at once: A/L stream, Z-score, and district. This project encodes that check as a rule-based expert system. The student answers four questions. The system then lists every degree they qualify for, the degrees in their field they do not yet reach, and an explanation of which condition passed or failed.

The desktop app is `uni_advisor_gui.py`. It calls SWI-Prolog through [pyswip](https://github.com/yuce/pyswip), loads `uni_advisor_rules.pl`, and that file consults the knowledge base in `uni_advisor_facts.pl`.

A student is eligible for a degree only when both of these hold:

- their stream is one of the degree's allowed streams
- their Z-score is at least the cutoff stored for their district

Career interest (medicine, engineering, IT, management, law, science, arts, or any) filters the lists. It is reported in the explanation and does not by itself grant eligibility.

## Key features

- Desktop consultation: stream, Z-score, district, and career interest, then **Submit**
- **Eligible Degrees** and **Not Yet Eligible (in your field)**, with the cutoff beside the student's Z-score
- Click a row for a written explanation: stream check, Z-score check (including the shortfall), interest check, and a verdict
- **View All Degrees** lists every programme in the knowledge base
- Text consultation in SWI-Prolog (`advise.`, `go.`, or `start.`) with `why(N).` and `why_not(N).`
- Menus in the extended Prolog session to list degrees, the 10 universities, and all 25 districts

## Knowledge base

`uni_advisor_facts.pl`, used by the GUI and by `uni_advisor_rules.pl`, contains:

| | Count |
|---|---|
| Government universities | 10 |
| Degree programmes | 57 |
| Districts | 25 |
| District Z-score cutoff facts | 1,425 |

Streams in this knowledge base: Physical Science, Bio Science, Commerce, and Arts.

The 1,425 cutoff facts are generated sample values. `Expert_System_Description.pdf` states that the cutoffs are illustrative and that real University Grants Commission cutoffs change yearly.

`uni_advisor.pl` is a smaller self-contained copy of the same idea: 16 programmes and the Colombo, Gampaha, and Kalutara districts. The two PDFs in this repository walk through that file, including a sample consultation.

## Tech stack

- **SWI-Prolog** — facts, eligibility rules, explanations, and the text consultation
- **Python 3** and **Tkinter** — the desktop interface
- **pyswip** — Prolog queries from Python

## Getting started

### Prerequisites

1. **SWI-Prolog** (required by pyswip)
   - Download a stable build from https://www.swi-prolog.org/download/stable
   - Add it to your system `PATH`
2. **Python 3** with Tkinter
   - https://www.python.org/downloads/
   - On the Windows installer, check **tcl/tk and IDLE**
   - On Debian or Ubuntu: `sudo apt install python3 python3-tk`
3. **pyswip**

```bash
pip install pyswip
```

### Run the GUI

From this folder:

```bash
python uni_advisor_gui.py
```

Keep `uni_advisor_gui.py`, `uni_advisor_rules.pl`, and `uni_advisor_facts.pl` in the same directory. The window opens on its own.

### How to use the GUI

1. Select an A/L stream: Physical Science, Bio Science, Commerce, or Arts.
2. Enter a Z-score, for example `1.85`.
3. Select a district (any of the 25 districts).
4. Select a career interest, or **Any (show all)**.
5. Click **✔ Submit**.
6. Read **Eligible Degrees** (green) and **Not Yet Eligible (in your field)** (red).
7. Click a degree row for the explanation.
8. Click **🔄 Reset** to clear the form.
9. Click **📋 View All Degrees** to list all 57 programmes.

### Run Prolog directly

Extended knowledge base (57 programmes, 25 districts):

```bash
swipl uni_advisor_rules.pl
```

Compact program documented in the PDFs (16 programmes, 3 districts):

```bash
swipl uni_advisor.pl
```

At the `?-` prompt:

```prolog
?- advise.
```

`go.` and `start.` start the same consultation. After the results, `why(N).` and `why_not(N).` explain a programme by its number or its code (for example `why(7).` or `why(aie).` in the compact program).

## Project structure

| File | Description |
|---|---|
| `uni_advisor_gui.py` | Tkinter GUI. Sends the student's answers to Prolog and shows the results. |
| `uni_advisor_rules.pl` | Rules, interactive consultation, and explanations. Consults the facts file. |
| `uni_advisor_facts.pl` | Universities, streams, districts, 57 degrees, and 1,425 cutoff facts. |
| `uni_advisor.pl` | Smaller self-contained Prolog program (16 degrees, 3 districts). |
| `Expert_System_Description.pdf` | Problem statement, reasoning rules, and a sample run of `uni_advisor.pl`. |
| `Prolog_Code_Explained.pdf` | Line-by-line explanation of `uni_advisor.pl`. |
| `LICENSE` | MIT License. |

## Troubleshooting

| Problem | Solution |
|---|---|
| `ModuleNotFoundError: No module named 'tkinter'` | Reinstall Python and check **tcl/tk and IDLE**, or on Debian/Ubuntu run `sudo apt install python3-tk` |
| `ModuleNotFoundError: No module named 'pyswip'` | Run `pip install pyswip` |
| `pyswip` cannot find SWI-Prolog | Install SWI-Prolog and add it to your system `PATH` |
| GUI opens but Submit does nothing, or the knowledge base fails to load | Keep `uni_advisor_gui.py`, `uni_advisor_rules.pl`, and `uni_advisor_facts.pl` in the same folder |

## License

This project is released under the [MIT License](LICENSE).

Copyright (c) 2026 Arosh Wijesinghe.
