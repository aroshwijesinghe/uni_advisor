"""
University Degree Eligibility Expert System — Tkinter GUI
==========================================================
Connects to the Prolog knowledge base (uni_advisor.pl) via pyswip
and provides a graphical interface for the consultation.

HOW TO RUN:
    1. Make sure SWI-Prolog is installed (https://www.swi-prolog.org/download/stable)
    2. Install pyswip:   pip install pyswip
    3. Run:              python uni_advisor_gui.py

Requirements:
    - SWI-Prolog installed and on PATH
    - Python 3.x with tkinter
    - pip install pyswip
"""

import os
import sys
import tkinter as tk
from tkinter import ttk, messagebox

# ---------------------------------------------------------------------------
#  Prolog Engine Wrapper
# ---------------------------------------------------------------------------

class PrologEngine:
    """Thin wrapper around pyswip that mirrors the Prolog expert system."""

    STREAMS   = {1: "physical_science", 2: "bio_science", 3: "commerce", 4: "arts"}
    DISTRICTS = {1: "colombo", 2: "gampaha", 3: "kalutara", 4: "kandy", 5: "matale",
                 6: "nuwara_eliya", 7: "galle", 8: "matara", 9: "hambantota", 10: "jaffna",
                 11: "kilinochchi", 12: "mannar", 13: "vavuniya", 14: "mullaitivu", 15: "batticaloa",
                 16: "ampara", 17: "trincomalee", 18: "kurunegala", 19: "puttalam", 20: "anuradhapura",
                 21: "polonnaruwa", 22: "badulla", 23: "monaragala", 24: "ratnapura", 25: "kegalle"}
    INTERESTS = {1: "medicine", 2: "engineering", 3: "it", 4: "management",
                 5: "law", 6: "science", 7: "arts", 8: "any"}

    def __init__(self):
        try:
            from pyswip import Prolog
        except ImportError:
            messagebox.showerror(
                "Missing dependency",
                "pyswip is not installed.\n\nRun:  pip install pyswip"
            )
            sys.exit(1)

        self.prolog = Prolog()

        # Locate the .pl file next to this script
        pl_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "uni_advisor_rules.pl")
        pl_path = pl_path.replace("\\", "/")
        self.prolog.consult(pl_path)

    # -- fact management -----------------------------------------------------

    def _retract_all(self, functor):
        try:
            list(self.prolog.query(f"retractall({functor}(_))"))
        except Exception:
            pass

    def set_student(self, stream: str, zscore: float, district: str, interest: str):
        for f in ("student_stream", "student_zscore", "student_district", "student_interest"):
            self._retract_all(f)
        self.prolog.assertz(f"student_stream({stream})")
        self.prolog.assertz(f"student_zscore({zscore})")
        self.prolog.assertz(f"student_district({district})")
        self.prolog.assertz(f"student_interest({interest})")

    # -- queries -------------------------------------------------------------

    def get_all_degrees(self):
        results = []
        for sol in self.prolog.query(
            "degree_id(N, Code), degree(Code, Name, UCode, _, Career), university(UCode, Uni)"
        ):
            results.append({
                "num": sol["N"], "code": str(sol["Code"]),
                "name": str(sol["Name"]), "uni": str(sol["Uni"]),
                "career": str(sol["Career"]),
            })
        return results

    def get_eligible(self):
        results = []
        for sol in self.prolog.query(
            "eligible(Code), matches_interest(Code), "
            "degree_id(N, Code), degree(Code, Name, UCode, _, _), university(UCode, Uni), "
            "student_zscore(Z), student_district(D), cutoff(Code, D, Min)"
        ):
            results.append({
                "num": sol["N"], "code": str(sol["Code"]),
                "name": str(sol["Name"]), "uni": str(sol["Uni"]),
                "zscore": sol["Z"], "cutoff": round(float(sol["Min"]), 4),
            })
        return results

    def get_not_eligible(self):
        results = []
        for sol in self.prolog.query(
            "field_not_eligible(Code), "
            "degree_id(N, Code), degree(Code, Name, UCode, _, _), university(UCode, Uni), "
            "student_zscore(Z), student_district(D), cutoff(Code, D, Min)"
        ):
            results.append({
                "num": sol["N"], "code": str(sol["Code"]),
                "name": str(sol["Name"]), "uni": str(sol["Uni"]),
                "zscore": sol["Z"], "cutoff": round(float(sol["Min"]), 4),
            })
        return results

    def explain(self, code: str):
        info = list(self.prolog.query(
            f"degree_id(N, {code}), degree({code}, Name, UCode, AllowedStreams, Career), university(UCode, Uni)"
        ))
        if not info:
            return None
        info = info[0]

        student = {}
        for sol in self.prolog.query("student_stream(S)"):
            student["stream"] = str(sol["S"])
        for sol in self.prolog.query("student_zscore(Z)"):
            student["zscore"] = sol["Z"]
        for sol in self.prolog.query("student_district(D)"):
            student["district"] = str(sol["D"])
        for sol in self.prolog.query("student_interest(I)"):
            student["interest"] = str(sol["I"])

        allowed = [str(s) for s in info["AllowedStreams"]]
        career  = str(info["Career"])

        stream_ok = student["stream"] in allowed

        cutoff_data = list(self.prolog.query(f"cutoff({code}, {student['district']}, Min)"))
        if cutoff_data:
            min_z = float(cutoff_data[0]["Min"])
            zscore_ok = student["zscore"] >= min_z
        else:
            min_z = None
            zscore_ok = None

        if student["interest"] == "any":
            interest_ok = True
        else:
            interest_ok = student["interest"] == career

        is_eligible = bool(list(self.prolog.query(f"eligible({code})")))

        return {
            "num": info["N"], "code": code,
            "name": str(info["Name"]), "uni": str(info["Uni"]),
            "allowed": allowed, "career": career,
            "student": student, "stream_ok": stream_ok,
            "zscore_ok": zscore_ok, "min_z": round(min_z, 4) if min_z is not None else None,
            "interest_ok": interest_ok, "is_eligible": is_eligible,
        }


# ---------------------------------------------------------------------------
#  Colour palette & style constants
# ---------------------------------------------------------------------------

BG_DARK       = "#1a1a2e"
BG_PANEL      = "#16213e"
BG_CARD       = "#0f3460"
ACCENT        = "#e94560"
ACCENT_HOVER  = "#ff6b81"
TEXT_PRIMARY   = "#eaeaea"
TEXT_SECONDARY = "#a0a0b0"
GREEN_OK      = "#2ecc71"
RED_FAIL      = "#e74c3c"
YELLOW_INFO   = "#f1c40f"
ENTRY_BG      = "#1c2a4a"
BORDER_COLOR  = "#2a3a5c"
SUBMIT_GREEN  = "#27ae60"
SUBMIT_HOVER  = "#2ecc71"
RESET_ORANGE  = "#e67e22"
RESET_HOVER   = "#f39c12"

FONT_TITLE    = ("Segoe UI", 16, "bold")
FONT_HEADING  = ("Segoe UI", 12, "bold")
FONT_BODY     = ("Segoe UI", 10)
FONT_SMALL    = ("Segoe UI", 9)
FONT_MONO     = ("Consolas", 10)
FONT_TREE     = ("Segoe UI", 9)


# ---------------------------------------------------------------------------
#  Application
# ---------------------------------------------------------------------------

class UniAdvisorApp:

    def __init__(self, root: tk.Tk):
        self.root = root
        self.root.title("University Admission Advisor — Sri Lanka")
        self.root.configure(bg=BG_DARK)
        self.root.minsize(1100, 700)

        # Centre window on screen
        w, h = 1200, 750
        sx = (self.root.winfo_screenwidth()  - w) // 2
        sy = (self.root.winfo_screenheight() - h) // 2
        self.root.geometry(f"{w}x{h}+{sx}+{sy}")

        # Prolog engine
        self.engine = PrologEngine()

        # Tk variables for inputs
        self.stream_var   = tk.StringVar(value="physical_science")
        self.zscore_var   = tk.StringVar(value="")
        self.district_var = tk.StringVar(value="Colombo")
        self.interest_var = tk.StringVar(value="any")

        self._configure_styles()
        self._build_ui()

    # -- ttk styles ----------------------------------------------------------

    def _configure_styles(self):
        style = ttk.Style()
        style.theme_use("clam")

        style.configure(".", background=BG_DARK, foreground=TEXT_PRIMARY, font=FONT_BODY)
        style.configure("TFrame",      background=BG_DARK)
        style.configure("TLabel",      background=BG_DARK,  foreground=TEXT_PRIMARY, font=FONT_BODY)
        style.configure("TRadiobutton", background=BG_PANEL, foreground=TEXT_PRIMARY, font=FONT_BODY,
                        indicatorcolor=ACCENT, focuscolor=BG_PANEL)
        style.map("TRadiobutton",
                  background=[("active", BG_CARD)],
                  foreground=[("active", TEXT_PRIMARY)])

        style.configure("Card.TFrame",       background=BG_PANEL)
        style.configure("Card.TLabel",       background=BG_PANEL, foreground=TEXT_PRIMARY)
        style.configure("Heading.TLabel",    background=BG_DARK,  foreground=ACCENT, font=FONT_HEADING)
        style.configure("CardHeading.TLabel", background=BG_PANEL, foreground=ACCENT, font=FONT_HEADING)
        style.configure("Secondary.TLabel",  background=BG_PANEL, foreground=TEXT_SECONDARY, font=FONT_SMALL)

        # Submit button (green)
        style.configure("Submit.TButton",
                        background=SUBMIT_GREEN, foreground="white",
                        font=("Segoe UI", 11, "bold"), padding=(16, 8))
        style.map("Submit.TButton",
                  background=[("active", SUBMIT_HOVER), ("disabled", "#555")])

        # Reset button (orange)
        style.configure("Reset.TButton",
                        background=RESET_ORANGE, foreground="white",
                        font=("Segoe UI", 11, "bold"), padding=(16, 8))
        style.map("Reset.TButton",
                  background=[("active", RESET_HOVER), ("disabled", "#555")])

        # View All button
        style.configure("ViewAll.TButton",
                        background=BG_CARD, foreground=TEXT_PRIMARY,
                        font=FONT_BODY, padding=(14, 6))
        style.map("ViewAll.TButton",
                  background=[("active", BORDER_COLOR)])

        # Treeview
        style.configure("Degrees.Treeview",
                        background=BG_PANEL, foreground=TEXT_PRIMARY,
                        fieldbackground=BG_PANEL, font=FONT_TREE,
                        rowheight=26, borderwidth=0)
        style.configure("Degrees.Treeview.Heading",
                        background=BG_CARD, foreground=ACCENT,
                        font=("Segoe UI", 9, "bold"))
        style.map("Degrees.Treeview",
                  background=[("selected", BG_CARD)],
                  foreground=[("selected", "white")])

    # -- UI construction -----------------------------------------------------

    def _build_ui(self):
        # ---- Title bar ----
        title_frame = ttk.Frame(self.root)
        title_frame.pack(fill="x", padx=20, pady=(12, 2))

        ttk.Label(title_frame, text="\U0001F393  University Admission Advisor",
                  font=FONT_TITLE, foreground=TEXT_PRIMARY).pack(side="left")
        ttk.Label(title_frame, text="Sri Lanka  \u2022  Expert System",
                  font=FONT_SMALL, foreground=TEXT_SECONDARY).pack(side="left", padx=(12, 0), pady=(5, 0))

        # Separator line
        tk.Frame(self.root, bg=ACCENT, height=2).pack(fill="x", padx=20, pady=(4, 8))

        # ---- Main body: left (input) + right (results) ----
        body = ttk.Frame(self.root)
        body.pack(fill="both", expand=True, padx=20, pady=(0, 10))
        body.columnconfigure(1, weight=1)
        body.rowconfigure(0, weight=1)

        self._build_input_panel(body)
        self._build_results_panel(body)

    # -- Left input panel (scrollable) ---------------------------------------

    def _build_input_panel(self, parent):
        # Outer frame with fixed width
        outer = ttk.Frame(parent, style="Card.TFrame")
        outer.grid(row=0, column=0, sticky="ns", padx=(0, 12))

        # Canvas + scrollbar for scrolling
        canvas = tk.Canvas(outer, bg=BG_PANEL, highlightthickness=0, width=290)
        scrollbar = ttk.Scrollbar(outer, orient="vertical", command=canvas.yview)
        canvas.configure(yscrollcommand=scrollbar.set)

        scrollbar.pack(side="right", fill="y")
        canvas.pack(side="left", fill="both", expand=True)

        # Inner frame inside canvas
        inner = tk.Frame(canvas, bg=BG_PANEL)
        canvas_window = canvas.create_window((0, 0), window=inner, anchor="nw")

        def _on_configure(event):
            canvas.configure(scrollregion=canvas.bbox("all"))
            canvas.itemconfig(canvas_window, width=event.width)

        inner.bind("<Configure>", _on_configure)
        canvas.bind("<Configure>", lambda e: canvas.itemconfig(canvas_window, width=e.width))

        # Mouse wheel scrolling
        def _on_mousewheel(event):
            canvas.yview_scroll(int(-1 * (event.delta / 120)), "units")
        canvas.bind_all("<MouseWheel>", _on_mousewheel)

        pad = {"padx": 14}

        # ── Stream ──
        tk.Label(inner, text="A/L Stream", bg=BG_PANEL, fg=ACCENT,
                 font=FONT_HEADING, anchor="w").pack(fill="x", pady=(14, 4), **pad)
        for val, label in [("physical_science", "Physical Science"),
                           ("bio_science", "Bio Science"),
                           ("commerce", "Commerce"),
                           ("arts", "Arts")]:
            ttk.Radiobutton(inner, text=label, variable=self.stream_var, value=val).pack(
                anchor="w", padx=22, pady=1)

        # ── Z-Score ──
        tk.Label(inner, text="Z-Score", bg=BG_PANEL, fg=ACCENT,
                 font=FONT_HEADING, anchor="w").pack(fill="x", pady=(12, 2), **pad)
        tk.Label(inner, text="Enter your Z-score (e.g. 1.85)", bg=BG_PANEL,
                 fg=TEXT_SECONDARY, font=FONT_SMALL, anchor="w").pack(fill="x", padx=22)
        self.zscore_entry = tk.Entry(inner, textvariable=self.zscore_var,
                                     bg=ENTRY_BG, fg=TEXT_PRIMARY,
                                     insertbackground=TEXT_PRIMARY,
                                     font=FONT_BODY, relief="flat", bd=6, width=14)
        self.zscore_entry.pack(anchor="w", padx=22, pady=(4, 0))

        # ── District (Combobox) ──
        tk.Label(inner, text="District", bg=BG_PANEL, fg=ACCENT,
                 font=FONT_HEADING, anchor="w").pack(fill="x", pady=(12, 4), **pad)
        
        district_names = [name.replace("_", " ").title() for name in self.engine.DISTRICTS.values()]
        self.district_combo = ttk.Combobox(inner, textvariable=self.district_var, values=district_names, state="readonly", font=FONT_BODY)
        self.district_combo.pack(fill="x", padx=22, pady=1)

        # ── Interest ──
        tk.Label(inner, text="Career Interest", bg=BG_PANEL, fg=ACCENT,
                 font=FONT_HEADING, anchor="w").pack(fill="x", pady=(12, 4), **pad)
        for val, label in [("medicine", "Medicine"), ("engineering", "Engineering"),
                           ("it", "IT"), ("management", "Management"),
                           ("law", "Law"), ("science", "Science"),
                           ("arts", "Arts"), ("any", "Any (show all)")]:
            ttk.Radiobutton(inner, text=label, variable=self.interest_var, value=val).pack(
                anchor="w", padx=22, pady=1)

        # ── Buttons ──
        btn_frame = tk.Frame(inner, bg=BG_PANEL)
        btn_frame.pack(fill="x", padx=14, pady=(16, 6))

        submit_btn = tk.Button(btn_frame, text="\u2714  Submit", bg=SUBMIT_GREEN,
                               fg="white", font=("Segoe UI", 11, "bold"),
                               activebackground=SUBMIT_HOVER, activeforeground="white",
                               relief="flat", cursor="hand2", bd=0, padx=10, pady=6,
                               command=self._on_submit)
        submit_btn.pack(fill="x", pady=(0, 6))

        reset_btn = tk.Button(btn_frame, text="\U0001F504  Reset", bg=RESET_ORANGE,
                              fg="white", font=("Segoe UI", 11, "bold"),
                              activebackground=RESET_HOVER, activeforeground="white",
                              relief="flat", cursor="hand2", bd=0, padx=10, pady=6,
                              command=self._on_reset)
        reset_btn.pack(fill="x", pady=(0, 6))

        view_btn = tk.Button(btn_frame, text="\U0001F4CB  View All Degrees", bg=BG_CARD,
                             fg=TEXT_PRIMARY, font=("Segoe UI", 10),
                             activebackground=BORDER_COLOR, activeforeground=TEXT_PRIMARY,
                             relief="flat", cursor="hand2", bd=0, padx=10, pady=5,
                             command=self._on_view_all)
        view_btn.pack(fill="x", pady=(0, 12))

    # -- Right results panel -------------------------------------------------

    def _build_results_panel(self, parent):
        right = ttk.Frame(parent)
        right.grid(row=0, column=1, sticky="nsew")
        right.rowconfigure(0, weight=3)
        right.rowconfigure(1, weight=2)
        right.rowconfigure(2, weight=3)
        right.columnconfigure(0, weight=1)

        tree_cols = ("num", "code", "name", "university", "cutoff", "zscore")
        col_defs = [("num", "#", 36), ("code", "Code", 80),
                    ("name", "Degree", 210), ("university", "University", 200),
                    ("cutoff", "Cutoff", 70), ("zscore", "Your Z", 70)]

        # ---- Eligible Degrees ----
        ef = ttk.Frame(right, style="Card.TFrame")
        ef.grid(row=0, column=0, sticky="nsew", pady=(0, 6))

        eh = tk.Frame(ef, bg=BG_PANEL)
        eh.pack(fill="x", padx=14, pady=(10, 4))
        tk.Label(eh, text="\u2705  Eligible Degrees", bg=BG_PANEL, fg=GREEN_OK,
                 font=FONT_HEADING).pack(side="left")
        self.elig_count = tk.Label(eh, text="", bg=BG_PANEL, fg=TEXT_SECONDARY, font=FONT_SMALL)
        self.elig_count.pack(side="right")

        self.elig_tree = ttk.Treeview(ef, columns=tree_cols, show="headings",
                                      style="Degrees.Treeview", selectmode="browse")
        for cid, text, w in col_defs:
            self.elig_tree.heading(cid, text=text)
            self.elig_tree.column(cid, width=w, minwidth=w,
                                 anchor="center" if cid in ("num", "cutoff", "zscore") else "w")
        self.elig_tree.pack(fill="both", expand=True, padx=14, pady=(0, 8))
        self.elig_tree.bind("<<TreeviewSelect>>", lambda e: self._on_select(self.elig_tree))

        # ---- Not Eligible Degrees ----
        nf = ttk.Frame(right, style="Card.TFrame")
        nf.grid(row=1, column=0, sticky="nsew", pady=(0, 6))

        nh = tk.Frame(nf, bg=BG_PANEL)
        nh.pack(fill="x", padx=14, pady=(10, 4))
        tk.Label(nh, text="\u274C  Not Yet Eligible (in your field)", bg=BG_PANEL,
                 fg=RED_FAIL, font=FONT_HEADING).pack(side="left")
        self.not_elig_count = tk.Label(nh, text="", bg=BG_PANEL, fg=TEXT_SECONDARY, font=FONT_SMALL)
        self.not_elig_count.pack(side="right")

        self.not_elig_tree = ttk.Treeview(nf, columns=tree_cols, show="headings",
                                          style="Degrees.Treeview", selectmode="browse")
        for cid, text, w in col_defs:
            self.not_elig_tree.heading(cid, text=text)
            self.not_elig_tree.column(cid, width=w, minwidth=w,
                                     anchor="center" if cid in ("num", "cutoff", "zscore") else "w")
        self.not_elig_tree.pack(fill="both", expand=True, padx=14, pady=(0, 8))
        self.not_elig_tree.bind("<<TreeviewSelect>>", lambda e: self._on_select(self.not_elig_tree))

        # ---- Explanation Panel ----
        xf = ttk.Frame(right, style="Card.TFrame")
        xf.grid(row=2, column=0, sticky="nsew")

        tk.Label(xf, text="\U0001F4DD  Explanation", bg=BG_PANEL, fg=ACCENT,
                 font=FONT_HEADING).pack(anchor="w", padx=14, pady=(10, 4))

        self.explain_text = tk.Text(xf, wrap="word", bg=BG_PANEL, fg=TEXT_PRIMARY,
                                    font=FONT_MONO, insertbackground=TEXT_PRIMARY,
                                    relief="flat", borderwidth=0, padx=14, pady=6,
                                    state="disabled", cursor="arrow")
        self.explain_text.pack(fill="both", expand=True, padx=14, pady=(0, 10))

        # Tag styles
        self.explain_text.tag_configure("ok",           foreground=GREEN_OK,   font=("Consolas", 10, "bold"))
        self.explain_text.tag_configure("fail",         foreground=RED_FAIL,   font=("Consolas", 10, "bold"))
        self.explain_text.tag_configure("info",         foreground=YELLOW_INFO, font=("Consolas", 10))
        self.explain_text.tag_configure("heading",      foreground=ACCENT,     font=("Segoe UI", 11, "bold"))
        self.explain_text.tag_configure("verdict_pass", foreground=GREEN_OK,   font=("Segoe UI", 11, "bold"))
        self.explain_text.tag_configure("verdict_fail", foreground=RED_FAIL,   font=("Segoe UI", 11, "bold"))
        self.explain_text.tag_configure("normal",       foreground=TEXT_PRIMARY, font=FONT_MONO)

        self._set_explain_placeholder()

    # -- helpers -------------------------------------------------------------

    def _clear_tree(self, tree):
        for item in tree.get_children():
            tree.delete(item)

    def _set_explain_placeholder(self):
        self.explain_text.configure(state="normal")
        self.explain_text.delete("1.0", "end")
        self.explain_text.insert("end",
            "  Fill in your details on the left and click Submit.\n"
            "  Then click any degree row to see a detailed explanation.\n", "info")
        self.explain_text.configure(state="disabled")

    # -- callbacks -----------------------------------------------------------

    def _on_submit(self):
        """Main action: assert student facts into Prolog and query results."""
        # Validate Z-score
        zscore_str = self.zscore_var.get().strip()
        if not zscore_str:
            messagebox.showwarning("Input Required", "Please enter your Z-score.")
            self.zscore_entry.focus_set()
            return
        try:
            zscore = float(zscore_str)
        except ValueError:
            messagebox.showwarning("Invalid Z-Score",
                                   "Z-score must be a number (e.g. 1.85).")
            self.zscore_entry.focus_set()
            return

        stream   = self.stream_var.get()
        district_display = self.district_var.get()
        district = district_display.lower().replace(" ", "_")
        interest = self.interest_var.get()

        # Assert facts into Prolog
        self.engine.set_student(stream, zscore, district, interest)

        # Query eligible degrees
        eligible = self.engine.get_eligible()
        not_elig = self.engine.get_not_eligible()

        # Populate eligible tree
        self._clear_tree(self.elig_tree)
        for d in eligible:
            self.elig_tree.insert("", "end", iid=d["code"],
                                 values=(d["num"], d["code"], d["name"],
                                         d["uni"], f"{d['cutoff']:.4f}", d["zscore"]))
        self.elig_count.configure(text=f"{len(eligible)} found")

        # Populate not-eligible tree
        self._clear_tree(self.not_elig_tree)
        for d in not_elig:
            self.not_elig_tree.insert("", "end", iid=d["code"],
                                     values=(d["num"], d["code"], d["name"],
                                             d["uni"], f"{d['cutoff']:.4f}", d["zscore"]))
        self.not_elig_count.configure(text=f"{len(not_elig)} found")

        # Update explanation placeholder
        self.explain_text.configure(state="normal")
        self.explain_text.delete("1.0", "end")
        self.explain_text.insert("end",
            f"  Results loaded: {len(eligible)} eligible, {len(not_elig)} not yet eligible.\n", "ok" if eligible else "info")
        self.explain_text.insert("end",
            "  Click on any degree row above to see the full explanation.\n", "info")
        self.explain_text.configure(state="disabled")

    def _on_reset(self):
        """Clear all inputs and results."""
        self.stream_var.set("physical_science")
        self.zscore_var.set("")
        self.district_var.set("Colombo")
        self.interest_var.set("any")
        self._clear_tree(self.elig_tree)
        self._clear_tree(self.not_elig_tree)
        self.elig_count.configure(text="")
        self.not_elig_count.configure(text="")
        self._set_explain_placeholder()

    def _on_view_all(self):
        """Show all 57 degrees in a pop-up window."""
        win = tk.Toplevel(self.root)
        win.title("All Degrees")
        win.configure(bg=BG_DARK)
        win.geometry("900x600")
        win.transient(self.root)
        win.grab_set()

        tk.Label(win, text="\U0001F4DA  All Available Degree Programmes", bg=BG_DARK,
                 fg=ACCENT, font=FONT_HEADING).pack(padx=18, pady=(16, 8), anchor="w")

        cols = ("num", "code", "name", "university", "career")
        tree = ttk.Treeview(win, columns=cols, show="headings", style="Degrees.Treeview")
        for cid, text, w in [("num", "#", 36), ("code", "Code", 80),
                              ("name", "Degree", 250), ("university", "University", 300),
                              ("career", "Field", 100)]:
            tree.heading(cid, text=text)
            tree.column(cid, width=w, minwidth=w, anchor="center" if cid == "num" else "w")
        
        # Add scrollbar for the popup
        scrollbar = ttk.Scrollbar(win, orient="vertical", command=tree.yview)
        tree.configure(yscrollcommand=scrollbar.set)
        scrollbar.pack(side="right", fill="y", pady=(0, 10))
        tree.pack(fill="both", expand=True, padx=(18, 0), pady=(0, 10))

        for d in self.engine.get_all_degrees():
            tree.insert("", "end",
                        values=(d["num"], d["code"], d["name"], d["uni"], d["career"]))

        tk.Button(win, text="Close", bg=ACCENT, fg="white", font=("Segoe UI", 10, "bold"),
                  relief="flat", padx=20, pady=4, cursor="hand2",
                  command=win.destroy).pack(pady=(0, 14))

    def _on_select(self, tree):
        """When a degree row is clicked, show its explanation."""
        selection = tree.selection()
        if not selection:
            return
        code = selection[0]

        info = self.engine.explain(code)
        if not info:
            return

        self.explain_text.configure(state="normal")
        self.explain_text.delete("1.0", "end")

        # Title
        self.explain_text.insert("end",
            f"  #{info['num']}  [{info['code']}]  {info['name']}\n", "heading")
        self.explain_text.insert("end", f"  {info['uni']}\n\n", "normal")

        # Stream
        student_s = info["student"]["stream"].replace("_", " ").title()
        allowed_s = ", ".join(s.replace("_", " ").title() for s in info["allowed"])
        if info["stream_ok"]:
            self.explain_text.insert("end", "  [\u2713] Stream: ", "ok")
            self.explain_text.insert("end",
                f"You are in {student_s}, which is accepted.\n", "normal")
        else:
            self.explain_text.insert("end", "  [\u2717] Stream: ", "fail")
            self.explain_text.insert("end",
                f"Accepts {allowed_s}, but you are in {student_s}.\n", "normal")

        # Z-score
        if info["min_z"] is not None:
            dist = info["student"]["district"].replace("_", " ").title()
            if info["zscore_ok"]:
                self.explain_text.insert("end", "  [\u2713] Z-Score: ", "ok")
                self.explain_text.insert("end",
                    f"{info['student']['zscore']} >= cutoff {info['min_z']:.4f} for {dist} district.\n",
                    "normal")
            else:
                self.explain_text.insert("end", "  [\u2717] Z-Score: ", "fail")
                diff = info['min_z'] - info['student']['zscore']
                self.explain_text.insert("end",
                    f"{info['student']['zscore']} < cutoff {info['min_z']:.4f} for {dist} district.\n",
                    "normal")
                self.explain_text.insert("end",
                    f"       (You are short by {diff:.4f})\n", "normal")
        else:
            self.explain_text.insert("end", "  [?] Z-Score: ", "info")
            self.explain_text.insert("end", "No cutoff data available.\n", "normal")

        # Interest
        career = info["career"].replace("_", " ").title()
        if info["interest_ok"]:
            self.explain_text.insert("end", "  [\u2713] Interest: ", "ok")
            if info["student"]["interest"] == "any":
                self.explain_text.insert("end", "Matches (you selected 'Any').\n", "normal")
            else:
                self.explain_text.insert("end",
                    f"Degree field is {career}, matches your goal.\n", "normal")
        else:
            self.explain_text.insert("end", "  [\u2139] Interest: ", "info")
            student_i = info["student"]["interest"].replace("_", " ").title()
            self.explain_text.insert("end",
                f"Degree field is {career}, not your stated goal ({student_i}).\n", "normal")

        # Verdict
        self.explain_text.insert("end",
            "\n  \u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"
            "\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500"
            "\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\n", "normal")
        if info["is_eligible"]:
            self.explain_text.insert("end",
                f"  VERDICT: \u2705 ELIGIBLE for {info['uni']}.\n", "verdict_pass")
        else:
            self.explain_text.insert("end",
                "  VERDICT: \u274C NOT eligible (one or more conditions failed).\n",
                "verdict_fail")

        self.explain_text.configure(state="disabled")


# ---------------------------------------------------------------------------
#  Entry point
# ---------------------------------------------------------------------------

def main():
    root = tk.Tk()
    app = UniAdvisorApp(root)
    root.mainloop()


if __name__ == "__main__":
    main()
