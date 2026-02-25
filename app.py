print("=== APP VERSION: 2026-02-04 FINAL STABLE FULL FEATURE ===")

import json, qrcode, io, base64, tempfile, openpyxl
import threading, webbrowser, time, os, sys, uuid

from flask import (
    Flask, request, jsonify,
    render_template, redirect,
    url_for, send_file
)

from database.db import get_connection, get_guest_by_id, set_winner

# =======================
# PDF (REPORTLAB)
# =======================
from reportlab.platypus import (
    SimpleDocTemplate, Table, TableStyle,
    Paragraph, Image, Spacer
)
from reportlab.lib.pagesizes import A4, landscape
from reportlab.lib import colors
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle

# =====================================================
# CONFIG
# =====================================================
def get_config_path():
    base = os.path.dirname(sys.executable) if getattr(sys, "frozen", False) \
           else os.path.dirname(os.path.abspath(__file__))
    return os.path.join(base, "config.json")

with open(get_config_path(), "r", encoding="utf-8") as f:
    CONFIG = json.load(f)

PUBLIC_BASE_URL = CONFIG["public_base_url"]

# =====================================================
# APP
# =====================================================
app = Flask(__name__, template_folder="templates", static_folder="static")

# =====================================================
# ANTI DOUBLE SUBMIT
# =====================================================
SUBMIT_TOKENS = set()

# =====================================================
# UTILITIES
# =====================================================
def to_title_case(name: str) -> str:
    return " ".join(w.capitalize() for w in name.strip().split())

# =====================================================
# DB HELPERS (UPDATED)
# =====================================================
def insert_guest(name, division, outfit_theme, shift):
    conn = get_connection()
    cur = conn.cursor()
    try:
        cur.execute(
            """
            INSERT INTO guests (name, division, outfit_theme, shift)
            VALUES (%s,%s,%s,%s)
            """,
            (name, division, outfit_theme, shift)
        )
        last_id = cur.lastrowid
        conn.commit()
        return last_id
    except Exception:
        conn.rollback()
        return None
    finally:
        cur.close()
        conn.close()

# =====================================================
# ROUTES BASIC
# =====================================================
@app.route("/")
def launcher():
    return render_template("launcher.html")

@app.route("/registrasi")
def registrasi():
    token = str(uuid.uuid4())
    SUBMIT_TOKENS.add(token)
    return render_template("registrasi.html", submit_token=token)

@app.route("/register_web", methods=["POST"])
def register_web():
    token = request.form.get("submit_token")

    if not token or token not in SUBMIT_TOKENS:
        return redirect(url_for("registrasi"))

    SUBMIT_TOKENS.remove(token)

    name = to_title_case(request.form["name"])

    reg_id = insert_guest(
        name,
        request.form["division"],
        request.form["outfit_theme"],
        request.form["shift"]
    )

    if not reg_id:
        return redirect(url_for("registrasi", dup=1))

    return redirect(url_for("register_success", reg_id=reg_id))

@app.route("/register_success/<int:reg_id>")
def register_success(reg_id):
    return render_template("register_success.html", reg_number=f"{reg_id:03d}")

@app.route("/panitia")
def panitia():
    return render_template("panitia.html")

# =====================================================
# QR
# =====================================================
@app.route("/qr")
def qr_page():
    reg_url = f"{PUBLIC_BASE_URL}/registrasi"
    qr = qrcode.make(reg_url)
    buf = io.BytesIO()
    qr.save(buf, format="PNG")
    return render_template(
        "qr_registrasi.html",
        qr_code=base64.b64encode(buf.getvalue()).decode(),
        reg_url=reg_url
    )

# =====================================================
# DASHBOARD API
# =====================================================
@app.route("/api/dashboard")
def dashboard_api():
    conn = get_connection()
    cur = conn.cursor(dictionary=True)

    cur.execute("SELECT COUNT(*) total FROM guests")
    total = cur.fetchone()["total"]

    cur.execute("""
        SELECT division, COUNT(*) total
        FROM guests GROUP BY division ORDER BY division
    """)
    per_divisi = cur.fetchall()

    cur.execute("""
        SELECT shift, COUNT(*) total
        FROM guests GROUP BY shift ORDER BY shift
    """)
    per_shift = cur.fetchall()

    cur.close()
    conn.close()

    return jsonify({
        "total": total,
        "per_divisi": per_divisi,
        "per_shift": per_shift
    })

@app.route("/dashboard")
def dashboard():
    return render_template("dashboard.html")

# =====================================================
# EXPORT EXCEL (UPDATED)
# =====================================================
@app.route("/export_excel")
def export_excel():
    from openpyxl import Workbook
    from openpyxl.styles import Font, Border, Side
    from openpyxl.utils import get_column_letter

    conn = get_connection()
    cur = conn.cursor(dictionary=True)

    cur.execute("""
        SELECT id, name, division, outfit_theme, shift, is_winner, created_at
        FROM guests
        ORDER BY shift, id
    """)
    rows = cur.fetchall()

    cur.close()
    conn.close()

    wb = Workbook()

    header_font = Font(bold=True)
    thin = Side(style="thin")
    border = Border(left=thin, right=thin, top=thin, bottom=thin)

    def auto_width(ws):
        for col in ws.columns:
            max_len = max(len(str(c.value)) if c.value else 0 for c in col)
            ws.column_dimensions[get_column_letter(col[0].column)].width = max_len + 3

    # =====================
    # SHEET RINGKASAN
    # =====================
    ws = wb.active
    ws.title = "Ringkasan"

    ws.append(["RINGKASAN EVENT"])
    ws["A1"].font = Font(bold=True, size=14)

    ws.append([])
    ws.append(["Total Peserta", len(rows)])
    ws.append(["Total Pemenang", sum(1 for r in rows if r["is_winner"])])

    shifts = {}
    divisions = {}

    for r in rows:
        shifts[r["shift"]] = shifts.get(r["shift"], 0) + 1
        divisions[r["division"]] = divisions.get(r["division"], 0) + 1

    ws.append([])
    ws.append(["Jumlah per Shift"])
    for s, c in shifts.items():
        ws.append([s, c])

    ws.append([])
    ws.append(["Jumlah per Divisi"])
    for d, c in divisions.items():
        ws.append([d, c])

    auto_width(ws)

    # =====================
    # SHEET PER SHIFT
    # =====================
    data_per_shift = {}
    for r in rows:
        data_per_shift.setdefault(r["shift"], []).append(r)

    for shift, data in data_per_shift.items():
        ws = wb.create_sheet(shift)

        headers = [
            "No", "No Registrasi", "Nama", "Divisi",
            "Tema Pakaian Adat", "Pemenang", "Waktu Daftar"
        ]
        ws.append(headers)

        for i, h in enumerate(headers, start=1):
            ws.cell(row=1, column=i).font = header_font
            ws.cell(row=1, column=i).border = border

        for i, r in enumerate(data, start=1):
            ws.append([
                i,
                r["id"],
                r["name"],
                r["division"],
                r["outfit_theme"],
                "YA" if r["is_winner"] else "TIDAK",
                r["created_at"].strftime("%Y-%m-%d %H:%M:%S")
            ])

        for row in ws.iter_rows(min_row=1, max_row=ws.max_row):
            for c in row:
                c.border = border

        auto_width(ws)

    # =====================
    # SAVE FILE
    # =====================
    tmp = tempfile.NamedTemporaryFile(delete=False, suffix=".xlsx")
    wb.save(tmp.name)

    return send_file(
        tmp.name,
        as_attachment=True,
        download_name="Peserta_Event.xlsx"
    )


# =====================================================
# EXPORT PDF (UPDATED)
# =====================================================
@app.route("/export_pdf/<division>")
def export_pdf_divisi(division):
    conn = get_connection()
    cur = conn.cursor(dictionary=True)

    cur.execute("""
        SELECT id, name, division, outfit_theme, shift, created_at
        FROM guests
        WHERE division=%s
        ORDER BY id
    """, (division,))
    rows = cur.fetchall()

    cur.close()
    conn.close()

    tmp = tempfile.NamedTemporaryFile(delete=False, suffix=".pdf")

    doc = SimpleDocTemplate(
        tmp.name,
        pagesize=landscape(A4),
        rightMargin=30, leftMargin=30,
        topMargin=30, bottomMargin=30
    )

    styles = getSampleStyleSheet()
    elements = []

    logo_path = os.path.join(app.static_folder, "logo.png")

    elements.append(
        Table([[
            Image(logo_path, 60, 60),
            Paragraph(
                "<b>16th Operasional JORR-W1</b><br/>PT Jakarta Lingkar Baratsatu",
                styles["Title"]
            )
        ]], colWidths=[80, 650])
    )

    elements.append(Spacer(1, 12))

    data = [[
        "No", "No Registrasi", "Nama",
        "Divisi", "Tema Pakaian", "Shift"
    ]]

    for i, r in enumerate(rows, start=1):
        data.append([
            i,
            r["id"],
            r["name"],
            r["division"],
            r["outfit_theme"],
            r["shift"]
        ])

    table = Table(data, repeatRows=1)
    table.setStyle(TableStyle([
        ("GRID", (0,0), (-1,-1), 0.5, colors.grey),
        ("FONT", (0,0), (-1,0), "Helvetica-Bold"),
        ("FONTSIZE", (0,0), (-1,-1), 9),
        ("ALIGN", (0,0), (1,-1), "CENTER")
    ]))

    elements.append(table)
    doc.build(elements)

    return send_file(
        tmp.name,
        as_attachment=True,
        download_name=f"Peserta_{division}.pdf"
    )


# =====================================================
# DOORPRIZE API
# =====================================================
@app.route("/api/doorprize/check", methods=["POST"])
def doorprize_check():
    guest = get_guest_by_id(int(request.json["id"]))
    if not guest:
        return jsonify({"status":"error","msg":"Tidak terdaftar"}), 404
    if guest["is_winner"]:
        return jsonify({"status":"error","msg":"Sudah menang"}), 400
    return jsonify({"status":"ok","data":guest})

@app.route("/api/doorprize/win", methods=["POST"])
def doorprize_win():
    gid = int(request.json["id"])
    set_winner(gid)
    return jsonify({"status":"ok","data":get_guest_by_id(gid)})

# =====================================================
# ENTRY
# =====================================================
if __name__ == "__main__":
    threading.Thread(
        target=lambda: (time.sleep(2), webbrowser.open("http://localhost:8080")),
        daemon=True
    ).start()

    from waitress import serve
    serve(app, host="0.0.0.0", port=8080)
