# University Admission Advisor

**A Prolog expert system with a Python Tkinter GUI that checks which Sri Lankan university degrees an A/L student can enter, using stream, Z-score, and district.**

By [Arosh Wijesinghe](https://github.com/aroshwijesinghe).

![SWI-Prolog](https://img.shields.io/badge/Prolog-SWI--Prolog-74283c)
![Python](https://img.shields.io/badge/Python-3.9%2B-3776AB?logo=python&logoColor=white)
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
- **Python 3.9+** and **Tkinter** — the desktop interface
- **pyswip** — Prolog queries from Python

## How to run

The app is a desktop window. Degree and cutoff data already live in the Prolog files, so there is no database to create and no `.env` file. No environment variables or API keys are required.

There is no automated test suite.

### Prerequisites

- **SWI-Prolog.** pyswip loads the shared library from an installed SWI-Prolog.
  - Windows: install a stable build from https://www.swi-prolog.org/download/stable and make sure `swipl` is on your PATH. The official installer records the home directory in `HKLM\Software\SWI\Prolog`, which pyswip uses to find `libswipl.dll`.
  - Debian or Ubuntu:

```bash
sudo apt install swi-prolog python3-tk python3-venv python3-pip
```

- **Python 3.9 or newer**, with Tkinter. The current pyswip release on PyPI, 0.3.3, requires Python 3.9 or newer.
  - Windows: install from https://www.python.org/downloads/. In the installer, check **tcl/tk and IDLE** and **Add python.exe to PATH**.
  - Debian or Ubuntu: Tkinter is the `python3-tk` package in the command above. A virtual environment does not replace that system package.

### 1. Clone

```bash
git clone https://github.com/aroshwijesinghe/uni_advisor.git
cd uni_advisor
```

### 2. Install pyswip

There is no `requirements.txt`. The only Python package is pyswip.

Linux:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install pyswip
```

Windows Command Prompt, from the same folder:

```bat
python -m venv .venv
.venv\Scripts\activate
pip install pyswip
```

Windows PowerShell:

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install pyswip
```

On Ubuntu, create the environment with `python3`. After activation, `python` and `pip` are the commands on both Linux and Windows.

### 3. Start the desktop app

Keep `uni_advisor_gui.py`, `uni_advisor_rules.pl`, and `uni_advisor_facts.pl` in this same directory. The rules file loads the facts with `consult('uni_advisor_facts.pl')`, and SWI-Prolog resolves that name next to `uni_advisor_rules.pl`.

With the virtual environment still activated:

```bash
python uni_advisor_gui.py
```

The same command is used on Windows after `.venv\Scripts\activate`.

### What you should see

A window titled **University Admission Advisor — Sri Lanka**. The explanation panel asks you to fill in the form and click Submit.

1. Select an A/L stream: Physical Science, Bio Science, Commerce, or Arts.
2. Enter a Z-score, for example `1.85`.
3. Select a district. Colombo is already selected. The list has all 25 districts.
4. Select a career interest, or **Any (show all)**.
5. Click **✔ Submit**.
6. Read **Eligible Degrees** (green) and **Not Yet Eligible (in your field)** (red). Each row shows the district cutoff beside your Z-score. Physical Science, Z-score `1.85`, Colombo, and Any produces **20 found** eligible and **1 found** not yet eligible (Artificial Intelligence at the University of Moratuwa, cutoff 2.0000).
7. Click a degree row for the explanation: stream, Z-score (including the shortfall when it fails), interest, and a verdict.
8. Click **🔄 Reset** to clear the form.
9. Click **📋 View All Degrees** to open a window titled **All Degrees** listing all 57 programmes. The main window opens at 1200×750, and that button sits under Reset. If it is below the left panel, drag that panel's scrollbar or make the window taller. The mouse wheel moves the panel on Windows (`MouseWheel`). On Linux that binding does not see the wheel, so use the scrollbar.

### 4. Text consultation in SWI-Prolog

`swipl` does not need the virtual environment. On Windows it is the same command once the installer has put it on PATH.

Extended knowledge base (57 programmes, 25 districts), from this folder:

```bash
swipl uni_advisor_rules.pl
```

The startup text is:

```text
University Admission Expert System (Extended) loaded.
  10 main government universities
  All 25 districts of Sri Lanka
  57 degree programmes

Type   advise.   (or  go.  or  start.)  to begin.
```

Compact program documented in the PDFs (16 programmes, Colombo, Gampaha, and Kalutara):

```bash
swipl uni_advisor.pl
```

```text
University Admission Expert System loaded.
Type   advise.   (or  go.  or  start.)  to begin.
```

At the `?-` prompt:

```prolog
?- advise.
```

`go.` and `start.` start the same consultation. Answers are numbers, then a Z-score such as `1.85`. In the extended session the district prompt is 1–25 and the following menu is 1–7 (7 exits). In the compact session the district prompt is 1–3 and the following menu is 1–5 (5 exits). The compact stream prompt also lists technology as 5; no programme in that file accepts that stream.

After the results, `why(N).` and `why_not(N).` explain a programme by its number or its code (for example `why(7).` or `why(aie).` in the compact program).

### Troubleshooting

| Problem | Solution |
|---|---|
| `ModuleNotFoundError: No module named 'tkinter'` | On Windows, reinstall Python and check **tcl/tk and IDLE**. On Debian or Ubuntu, `sudo apt install python3-tk`. The virtual environment uses that system package. |
| `ModuleNotFoundError: No module named 'pyswip'` | Activate the virtual environment, then run `pip install pyswip`. |
| `pyswip.core.SwiPrologNotFoundError: SWI-Prolog not found` | Install SWI-Prolog. On Linux, `swipl` must be on `PATH` (`swipl --version`). On Windows, use the official installer so the `Software\SWI\Prolog` registry key exists. If the library is still missing, set both `LIBSWIPL_PATH` (full path to `libswipl.so` or `libswipl.dll`) and `SWI_HOME_DIR` (the SWI-Prolog home directory). pyswip uses that pair only when both are set. |
| `source_sink 'uni_advisor_facts.pl' does not exist` | Put `uni_advisor_rules.pl` and `uni_advisor_facts.pl` back in the same folder. The rules file consults the facts file by that relative name. |
| Submit only opens a dialog | Enter a numeric Z-score. An empty box asks for a Z-score; anything that is not a number asks for a number such as `1.85`. |
| **View All Degrees** is below the left panel | The window opens at 1200×750. Drag the scrollbar beside the form, or make the window taller. On Linux the mouse wheel does not scroll that panel, because the code listens for the Windows `MouseWheel` event. |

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

## License

This project is released under the [MIT License](LICENSE).

Copyright (c) 2026 Arosh Wijesinghe.
