# University Admission Advisor — Expert System (Sri Lanka)

A Prolog-based expert system with a **Python Tkinter GUI** that advises
Sri Lankan A/L students which university degree programmes they are eligible for,
based on their A/L stream, Z-score, and district.

---

## Project Files

| File | Description |
|---|---|
| `uni_advisor_facts.pl` | Contains all data: degree facts, streams, districts, and 1,425 explicit Z-score cutoffs |
| `uni_advisor_rules.pl` | Contains the logic, rules, and interactive consultation system (consults facts file) |
| `uni_advisor_gui.py` | Python Tkinter GUI that connects to the Prolog engine |
| `README.md` | This file — setup and usage instructions |
| `Expert_System_Description.pdf` | System description document |
| `Prolog_Code_Explained.pdf` | Prolog code explanation document |

---

## Prerequisites

1. **SWI-Prolog** (required by pyswip)
   - Download from: https://www.swi-prolog.org/download/stable
   - During installation, make sure it is added to your system PATH.

2. **Python 3.x** with **tkinter**
   - Download from: https://www.python.org/downloads/
   - During installation, make sure **"tcl/tk and IDLE"** is checked.

3. **pyswip** Python package
   - Install by running:
     ```
     pip install pyswip
     ```

---

## How to Run the GUI

Open a terminal (Command Prompt or PowerShell) and run:

```
cd "c:\Users\USER\Desktop\sem 4\deductive reasoning & logical programming\assignment"
python uni_advisor_gui.py
```

The GUI window will open automatically.

---

## How to Use

1. **Select your A/L Stream** (Physical Science, Bio Science, Commerce, Arts, or Technology)
2. **Enter your Z-Score** (e.g. `1.85`)
3. **Select your District** (Colombo, Gampaha, Kandy, Jaffna, or any of the 25 districts)
4. **Select your Career Interest** (Medicine, Engineering, IT, etc. or "Any" to see all)
5. Click the green **✔ Submit** button
6. View results:
   - **Eligible Degrees** — degrees you qualify for (green section)
   - **Not Yet Eligible** — degrees in your field where your Z-score is too low (red section)
7. **Click any degree row** to see a detailed **Explanation** (stream check, Z-score check, interest check, and verdict)
8. Click **🔄 Reset** to clear everything and start over
9. Click **📋 View All Degrees** to see all 57 degree programmes

---

## Running the Prolog Code Directly (without GUI)

You can also run the expert system directly in SWI-Prolog:

```
swipl uni_advisor_rules.pl
```

Then type:
```prolog
?- advise.
```

---

## Troubleshooting

| Problem | Solution |
|---|---|
| `ModuleNotFoundError: No module named 'tkinter'` | Reinstall Python and check **"tcl/tk and IDLE"** during installation |
| `ModuleNotFoundError: No module named 'pyswip'` | Run `pip install pyswip` |
| `pyswip` cannot find SWI-Prolog | Make sure SWI-Prolog is installed and added to your system PATH |
| GUI opens but Submit does nothing | Make sure both `.pl` files are in the same folder as `uni_advisor_gui.py` |
