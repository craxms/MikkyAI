"""Mikki-AI.  Install: pip install PySide6   Run: python mikki_ai.py"""
import ctypes, json, re, subprocess, sys, time
from datetime import datetime
from pathlib import Path

from PySide6.QtCore import Qt, QEvent, QEasingCurve, QPoint, QPointF, QRectF, QSize, QTimer, QPropertyAnimation
from PySide6.QtGui import QColor, QCursor, QFont, QPainterPath, QIcon, QKeySequence, QPainter, QPen, QPixmap, QShortcut
from PySide6.QtWidgets import *

try:
    import winsound
except ImportError:
    winsound = None

# When frozen by PyInstaller, __file__ points into the temporary _MEIPASS folder,
# so persistent data must live next to the .exe instead.
if getattr(sys, "frozen", False):
    DIR = Path(sys.executable).resolve().parent
else:
    DIR = Path(__file__).resolve().parent

CHATS, CONFIG = DIR / "sessions", DIR / "config.json"
MODELS = ["Mikki-AI-OPENv01", "Mikki-AI-Turbo", "Mikki-AI-Coder"]
# background, sidebar, surface, text, muted, accent, text on accent
THEMES = {
    "Graphite": ("#17171C", "#111115", "#22222A", "#ECECF1", "#8E8E9E", "#8B7CF6", "#FFFFFF"),
    "Paper": ("#FFFFFF", "#F4F4F6", "#EDEDF1", "#1B1B22", "#73737F", "#4F46E5", "#FFFFFF"),
    "Lagoon": ("#0E1B20", "#0A1418", "#17292F", "#E3F1F0", "#7F9C9E", "#2DD4BF", "#06211E"),
}
QSS = """
* {{ font-family: 'Segoe UI'; font-size: 14px; color: {text}; }}
QMainWindow, QDialog, QMessageBox, QMenu, #page {{ background: {bg}; }}
#side {{ background: {side}; }}
QScrollArea, #column {{ background: transparent; border: none; }}
QLabel {{ background: transparent; }}
#muted {{ color: {muted}; font-size: 12px; }}
#h1 {{ font-size: 30px; font-weight: 600; }}
#logo {{ font-size: 19px; font-weight: 700; }}
QMenu {{ border: 1px solid {surface}; padding: 6px; }}
QMenu::item {{ padding: 7px 22px; }}
QMenu::item:selected {{ background: {surface}; }}
QMessageBox QPushButton, QInputDialog QPushButton {{ background: {surface}; border: none; border-radius: 8px; padding: 7px 20px; }}
QLineEdit, QPlainTextEdit {{ background: {surface}; border: none; padding: 8px 10px; }}
#search {{ background: transparent; }}
#composer QPlainTextEdit {{ background: transparent; font-size: 15px; }}
#code QPlainTextEdit {{ background: transparent; font-family: Consolas; font-size: 13px; }}
QScrollBar:vertical {{ background: transparent; width: 8px; }}
QScrollBar::handle:vertical {{ background: {surface}; border-radius: 4px; min-height: 30px; }}
QScrollBar::add-line, QScrollBar::sub-line, QScrollBar::add-page, QScrollBar::sub-page {{ background: none; height: 0; }}
"""


def resource_path(relative: str) -> Path:
    """Path to a bundled resource: _MEIPASS in a frozen .exe, source dir otherwise."""
    if getattr(sys, "frozen", False):
        base = Path(getattr(sys, "_MEIPASS", Path(sys.executable).resolve().parent))
    else:
        base = Path(__file__).resolve().parent
    return base / relative


def app_icon(background, foreground):
    pix = QPixmap(256, 256)
    pix.fill(Qt.transparent)
    p = QPainter(pix)
    p.setRenderHint(QPainter.Antialiasing)
    p.setPen(Qt.NoPen)
    p.setBrush(QColor(background))
    p.drawRoundedRect(8, 8, 240, 240, 62, 62)
    p.setBrush(Qt.NoBrush)
    p.setPen(QPen(QColor(foreground), 28, Qt.SolidLine, Qt.RoundCap, Qt.RoundJoin))
    p.drawPolyline([QPoint(68, 184), QPoint(68, 76), QPoint(128, 144), QPoint(188, 76), QPoint(188, 184)])
    p.end()
    return QIcon(pix)


def paint_frame(window, theme):
    """Colors the Windows title bar and border. Full color needs Windows 11."""
    if sys.platform != "win32":
        return
    bg, _, _, text = THEMES[theme][:4]
    hwnd = ctypes.c_void_p(int(window.winId()))

    def colorref(color):
        c = QColor(color)
        return c.red() | c.green() << 8 | c.blue() << 16

    dark = int(QColor(bg).lightness() < 128)
    # dark mode, border, caption, caption text
    for attr, value in ((20, dark), (34, colorref(bg)), (35, colorref(bg)), (36, colorref(text))):
        data = ctypes.c_int(value)
        ctypes.windll.dwmapi.DwmSetWindowAttribute(hwnd, attr, ctypes.byref(data), 4)


C = {}  # colors of the current theme
GLYPHS = {"＋": "plus", "⚙": "gear", "☰": "menu", "📎": "clip", "↑": "up", "⋯": "more", "⧉": "copy", "▶": "play", "←": "back"}


def smooth(widget):
    p = QPainter(widget)
    p.setRenderHints(QPainter.Antialiasing | QPainter.TextAntialiasing)
    return p


def shape(p, widget, fill, line=None, radius=12):
    p.setPen(QPen(QColor(line), 1.4) if line else Qt.NoPen)
    p.setBrush(QColor(fill) if fill else Qt.NoBrush)
    r = QRectF(widget.rect()).adjusted(1, 1, -1, -1)
    radius = min(radius, r.height() / 2)
    p.drawRoundedRect(r, radius, radius)


def draw_icon(p, name, x, y, color):
    """Vector icons on an 18x18 grid, so they stay sharp at any Windows scaling."""
    p.save()
    p.translate(x, y)
    p.setPen(QPen(QColor(color), 1.7, Qt.SolidLine, Qt.RoundCap, Qt.RoundJoin))
    p.setBrush(Qt.NoBrush)

    def line(*points):
        p.drawPolyline([QPointF(a, b) for a, b in zip(points[::2], points[1::2])])

    if name == "plus":
        line(9, 3, 9, 15), line(3, 9, 15, 9)
    elif name == "menu":
        line(3, 5, 15, 5), line(3, 9, 15, 9), line(3, 13, 15, 13)
    elif name == "up":
        line(9, 15, 9, 3), line(4, 8, 9, 3, 14, 8)
    elif name == "back":
        line(15, 9, 3, 9), line(8, 4, 3, 9, 8, 14)
    elif name == "play":
        line(5, 3, 15, 9, 5, 15, 5, 3)
    elif name == "copy":
        p.drawRoundedRect(QRectF(6, 6, 9, 10), 2, 2)
        line(3, 12, 3, 3, 4, 2, 11, 2)
    elif name == "more":
        p.setBrush(QColor(color))
        for dx in (3, 9, 15):
            p.drawEllipse(QPointF(dx, 9), 0.7, 0.7)
    elif name == "gear":
        p.drawEllipse(QPointF(9, 9), 4.8, 4.8)
        p.drawEllipse(QPointF(9, 9), 1.6, 1.6)
        for i in range(8):
            p.save()
            p.translate(9, 9)
            p.rotate(i * 45)
            line(0, -5.5, 0, -7.5)
            p.restore()
    elif name == "clip":
        path = QPainterPath(QPointF(13, 5))
        path.lineTo(13, 12)
        path.cubicTo(13, 18, 5, 18, 5, 12)
        path.lineTo(5, 4.5)
        path.cubicTo(5, 0.5, 10.5, 0.5, 10.5, 4.5)
        path.lineTo(10.5, 11.5)
        path.cubicTo(10.5, 13.5, 7.5, 13.5, 7.5, 11.5)
        path.lineTo(7.5, 5)
        p.drawPath(path)
    elif name == "check":
        line(4, 9.5, 7.5, 13, 14, 5.5)
    p.restore()


class Card(QFrame):
    def __init__(self, kind):
        super().__init__()
        self.kind = kind

    def paintEvent(self, _):
        p = smooth(self)
        fill, line, radius = {"composer": (C["surface"], None, 28), "bubble": (C["surface"], None, 18),
                              "code": (C["side"], C["surface"], 14), "toast": (C["surface"], None, 24)}[self.kind]
        if self.kind == "composer" and self.findChild(QPlainTextEdit).hasFocus():
            line = C["accent"]
        shape(p, self, fill, line, radius)
        if self.kind == "toast":
            p.setPen(Qt.NoPen)
            p.setBrush(QColor(C["accent"]))
            p.drawEllipse(QRectF(12, self.height() / 2 - 12, 24, 24))
            draw_icon(p, "check" if self.ok else "more", 15, self.height() / 2 - 9, C["on"])


class Field(QLineEdit):
    def paintEvent(self, event):
        p = smooth(self)
        shape(p, self, C["surface"], C["accent"] if self.hasFocus() else None, 12)
        p.end()
        super().paintEvent(event)


class Button(QPushButton):
    def __init__(self, text, kind):
        self.glyph = GLYPHS.get(text[:1], "")
        super().__init__(text[1:].strip() if self.glyph else text)
        self.kind = kind
        self.setAttribute(Qt.WA_Hover)

    def sizeHint(self):
        width = self.fontMetrics().horizontalAdvance(self.text()) + 30 + (24 if self.glyph else 0)
        return QSize(width if self.text() else 38, 50 if self.kind == "card" else 38)

    def minimumSizeHint(self):
        return QSize(38, self.sizeHint().height())

    def paintEvent(self, _):
        p = smooth(self)
        hover, on = self.underMouse(), self.isChecked()
        fill, line, color = None, None, C["text"]
        if self.kind in ("primary", "send"):
            fill, color = QColor(C["accent"]).lighter(110 if hover else 100), C["on"]
            if not self.isEnabled():
                fill, color = C["side"], C["muted"]
        elif self.kind == "card":
            fill, line = C["surface"], C["accent"] if hover or on else None
        else:
            fill = C["surface"] if hover or on else None
            color = C["muted"] if self.kind == "icon" and not hover else color
        if self.hasFocus() and self.kind not in ("primary", "send"):
            line = C["accent"]
        shape(p, self, fill, line, 19 if self.kind == "send" else 14 if self.kind == "card" else 12)
        icon = 18 if self.glyph else 0
        gap = 9 if self.glyph and self.text() else 0
        space = self.width() - 24 - icon - gap
        text = self.fontMetrics().elidedText(self.text(), Qt.ElideRight, max(0, space)) if self.text() else ""
        total = icon + gap + self.fontMetrics().horizontalAdvance(text)
        centered = self.kind in ("primary", "send", "icon") or not self.text()
        x = (self.width() - total) / 2 if centered else 14
        if self.glyph:
            draw_icon(p, self.glyph, x, (self.height() - 18) / 2, color)
        p.setPen(QColor(color))
        p.drawText(QRectF(x + icon + gap, 0, self.width(), self.height()), Qt.AlignVCenter | Qt.AlignLeft, text)
        if on and self.kind == "card":
            draw_icon(p, "check", self.width() - 34, (self.height() - 18) / 2, C["accent"])


def button(text, action, name="", checked=None):
    b = Button(text, name)
    b.setCursor(Qt.PointingHandCursor)
    if checked is not None:
        b.setCheckable(True)
        b.setChecked(checked)
    b.clicked.connect(lambda *_: action())
    return b


def label(text, name="", wrap=True):
    w = QLabel(text)
    w.setObjectName(name)
    w.setTextFormat(Qt.PlainText)
    w.setWordWrap(wrap)
    return w


def read_json(path, default):
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except (OSError, ValueError):
        return default


def scroller():
    area, body = QScrollArea(), QWidget()
    area.setWidgetResizable(True)
    area.setHorizontalScrollBarPolicy(Qt.ScrollBarAlwaysOff)
    body.setObjectName("column")
    layout = QVBoxLayout(body)
    layout.setAlignment(Qt.AlignTop)
    area.setWidget(body)
    return area, layout


def clear(layout):
    while layout.count():
        w = layout.takeAt(0).widget()
        if w:
            w.hide()
            w.deleteLater()


class Mikki(QMainWindow):
    def __init__(self):
        super().__init__()
        cfg = read_json(CONFIG, {})
        self.theme = cfg.get("theme") if cfg.get("theme") in THEMES else "Graphite"
        self.model = cfg.get("model") if cfg.get("model") in MODELS else MODELS[0]
        self.muted, self.smooth = cfg.get("muted", False), cfg.get("smooth_stream", True)
        self.toast_box = None
        self.setWindowTitle("Mikki-AI")
        self.resize(1140, 760)
        self.setMinimumSize(800, 560)

        root = QWidget()
        root.setObjectName("page")
        self.setCentralWidget(root)
        row = QHBoxLayout(root)
        row.setContentsMargins(0, 0, 0, 0)
        row.setSpacing(0)

        self.side = QFrame()
        self.side.setObjectName("side")
        self.side.setFixedWidth(270)
        s = QVBoxLayout(self.side)
        s.setContentsMargins(14, 18, 14, 14)
        s.setSpacing(10)
        s.addWidget(label("Mikki-AI", "logo"))
        s.addWidget(button("＋  New chat", self.new_chat, "primary"))
        self.search = Field(placeholderText="Search chats")
        self.search.setObjectName("search")
        self.search.textChanged.connect(self.fill_history)
        s.addWidget(self.search)
        area, self.history = scroller()
        self.history.setContentsMargins(0, 0, 0, 0)
        s.addWidget(area)
        s.addWidget(button("⚙  Settings", self.open_settings))
        row.addWidget(self.side)

        main = QVBoxLayout()
        main.setContentsMargins(16, 12, 16, 16)
        row.addLayout(main)
        head = QHBoxLayout()
        head.addWidget(button("☰", self.toggle_side))
        self.title = label("", wrap=False)
        self.title.setMinimumWidth(1)
        head.addWidget(self.title, 1)
        self.status = label("", "muted", False)
        head.addWidget(self.status)
        main.addLayout(head)

        self.pages = QStackedWidget()
        main.addWidget(self.pages)
        chat_page = QWidget()
        col = QVBoxLayout(chat_page)
        col.setContentsMargins(0, 0, 0, 0)
        self.scroll, self.messages = scroller()
        self.messages.setSpacing(18)
        col.addWidget(self.centered(self.scroll), 1)
        composer = Card("composer")
        composer.setObjectName("composer")
        c = QHBoxLayout(composer)
        c.setContentsMargins(8, 6, 8, 6)
        clip = button("📎", self.attach, "icon")
        clip.setToolTip("Attach a file")
        c.addWidget(clip, 0, Qt.AlignBottom)
        self.entry = QPlainTextEdit()
        self.entry.setPlaceholderText("Message Mikki-AI")
        self.entry.setFixedHeight(40)
        self.entry.setTabChangesFocus(True)
        self.entry.installEventFilter(self)
        self.entry.textChanged.connect(self.fit_entry)
        c.addWidget(self.entry, 1)
        self.send_btn = button("↑", self.send, "send")
        self.send_btn.setFixedSize(38, 38)
        self.send_btn.setEnabled(False)
        c.addWidget(self.send_btn, 0, Qt.AlignBottom)
        col.addWidget(self.centered(composer))
        self.pages.addWidget(chat_page)
        area, self.settings = scroller()
        self.settings.setSpacing(8)
        self.pages.addWidget(self.centered(area))

        for keys, action in (("Ctrl+N", self.new_chat), ("Ctrl+B", self.toggle_side),
                             ("Ctrl+F", self.focus_search), ("Esc", self.show_chat)):
            QShortcut(QKeySequence(keys), self, activated=action)
        self.apply_theme()
        QApplication.instance().installEventFilter(self)
        self.new_chat()

    def eventFilter(self, obj, event):
        if event.type() == QEvent.Show and isinstance(obj, QDialog):
            paint_frame(obj, self.theme)
        if obj is getattr(self, "entry", None) and event.type() in (QEvent.FocusIn, QEvent.FocusOut):
            obj.parentWidget().update()
        if (obj is getattr(self, "entry", None) and event.type() == QEvent.KeyPress
                and event.key() in (Qt.Key_Return, Qt.Key_Enter)
                and not event.modifiers() & Qt.ShiftModifier):
            self.send()
            return True
        return super().eventFilter(obj, event)

    def fit_entry(self):
        lines = int(self.entry.document().size().height())
        self.entry.setFixedHeight(min(160, max(40, lines * 21 + 19)))
        self.send_btn.setEnabled(bool(self.entry.toPlainText().strip()))

    def centered(self, widget):
        box = QWidget()
        h = QHBoxLayout(box)
        h.setContentsMargins(0, 0, 0, 0)
        widget.setMaximumWidth(780)
        h.addStretch(1)
        h.addWidget(widget, 100)
        h.addStretch(1)
        return box

    def apply_theme(self):
        keys = ("bg", "side", "surface", "text", "muted", "accent", "on")
        colors = dict(zip(keys, THEMES[self.theme]))
        C.update(colors)
        app = QApplication.instance()
        app.setStyleSheet(QSS.format(**colors))
        app.setWindowIcon(app_icon(colors["accent"], colors["on"]))
        paint_frame(self, self.theme)

    def toast(self, text):
        if self.toast_box:
            self.toast_box.hide()
            self.toast_box.deleteLater()
        t = self.toast_box = Card("toast")
        t.ok = text.startswith("✓")
        t.setParent(self)
        h = QHBoxLayout(t)
        h.setContentsMargins(48, 13, 22, 13)
        h.addWidget(label(text.removeprefix("✓ "), wrap=False))
        t.adjustSize()
        x = (self.width() - t.width()) // 2
        anim = QPropertyAnimation(t, b"pos", t)
        anim.setDuration(260)
        anim.setEasingCurve(QEasingCurve.OutCubic)
        anim.setStartValue(QPoint(x, -t.height()))
        anim.setEndValue(QPoint(x, 58))
        t.show()
        t.raise_()
        anim.start()
        QTimer.singleShot(2800, t, t.hide)

    # ---------- chats ----------
    def new_chat(self):
        self.open_chat({"id": datetime.now().strftime("%Y%m%d_%H%M%S_%f"), "title": "", "history": []})

    def open_chat(self, chat):
        self.chat = chat
        self.show_chat()
        clear(self.messages)
        for m in chat["history"]:
            self.bubble(m)
        if not chat["history"]:
            mark = QLabel()
            mark.setPixmap(QApplication.windowIcon().pixmap(72, 72))
            hour = datetime.now().hour
            hello = label("Good morning" if 5 <= hour < 12 else "Good afternoon" if 12 <= hour < 18 else "Good evening", "h1")
            hello.setAlignment(Qt.AlignCenter)
            self.messages.addSpacing(150)
            self.messages.addWidget(mark, 0, Qt.AlignHCenter)
            self.messages.addWidget(hello)
        self.title.setText(chat["title"] or "New chat")
        self.status.setText(self.model)
        self.fill_history()
        self.entry.setFocus()

    def chats(self):
        found = []
        for p in CHATS.glob("*.json"):
            d = read_json(p, None)
            if isinstance(d, dict) and d.get("history"):
                first = d["history"][0]["text"][:40]
                found.append({**d, "id": p.stem, "title": d.get("title") or first,
                              "updated": d.get("updated", p.stat().st_mtime)})
        return sorted(found, key=lambda d: d["updated"], reverse=True)

    def save(self, chat):
        CHATS.mkdir(exist_ok=True)
        chat["updated"] = time.time()
        (CHATS / f"{chat['id']}.json").write_text(json.dumps(chat, ensure_ascii=False, indent=2), encoding="utf-8")
        self.fill_history()

    def fill_history(self, *_):
        for i in reversed(range(self.history.count())):
            w = self.history.takeAt(i).widget()
            w.hide()
            w.deleteLater()
        query, group = self.search.text().lower(), None
        for chat in self.chats():
            if query not in (chat["title"] + " ".join(m["text"] for m in chat["history"])).lower():
                continue
            days = (datetime.now().date() - datetime.fromtimestamp(chat["updated"]).date()).days
            name = "Today" if days <= 0 else "Yesterday" if days == 1 else "Earlier"
            if name != group:
                group = name
                self.history.addWidget(label(name, "muted"))
            title = chat["title"]
            b = button(title[:22] + ("…" if len(title) > 22 else ""), lambda c=chat: self.open_chat(c),
                       checked=chat["id"] == self.chat["id"])
            b.setToolTip(title)
            b.setContextMenuPolicy(Qt.CustomContextMenu)
            b.customContextMenuRequested.connect(lambda pos, c=chat, w=b: self.chat_menu(c, w.mapToGlobal(pos)))
            line = QWidget()
            h = QHBoxLayout(line)
            h.setContentsMargins(0, 0, 0, 0)
            h.setSpacing(2)
            h.addWidget(b, 1)
            more = button("⋯", lambda c=chat: self.chat_menu(c, QCursor.pos()), "icon")
            more.setToolTip("Rename or delete")
            h.addWidget(more)
            self.history.addWidget(line)

    def chat_menu(self, chat, pos):
        menu = QMenu(self)
        rename, delete = menu.addAction("Rename"), menu.addAction("Delete")
        picked = menu.exec(pos)
        if chat["id"] == self.chat["id"]:
            chat = self.chat
        if picked == rename:
            name, ok = QInputDialog.getText(self, "Rename chat", "Name:", text=chat["title"])
            if ok and name.strip():
                chat["title"] = name.strip()
                self.save(chat)
                self.title.setText(self.chat["title"] or "New chat")
                self.toast("✓ Chat renamed")
        elif picked == delete:
            self.delete_chat(chat)

    def delete_chat(self, chat):
        if QMessageBox.question(self, "Delete chat", "Delete this chat permanently?") != QMessageBox.Yes:
            return
        chat["deleted"] = True
        if chat["id"] == self.chat["id"]:
            self.chat["deleted"] = True
        (CHATS / f"{chat['id']}.json").unlink(missing_ok=True)
        if chat["id"] == self.chat["id"]:
            self.new_chat()
        else:
            self.fill_history()
        self.toast("✓ Chat deleted")

    # ---------- messages ----------
    def bubble(self, msg, animate=False):
        user = msg["role"] == "YOU"
        box = QWidget()
        v = QVBoxLayout(box)
        v.setContentsMargins(4, 0, 4, 0)
        if not user:
            v.addWidget(label(f"{msg['role']}   {msg['time']}", "muted"))
        for i, part in enumerate(re.split(r"```([\w+#-]*\n.*?)```", msg["text"], flags=re.S)):
            if i % 2:
                lang, code = part.split("\n", 1)
                v.addWidget(self.code_card(lang, code.rstrip()))
            elif part.strip():
                text = label(part.strip())
                text.setTextInteractionFlags(Qt.TextSelectableByMouse)
                if user:
                    frame = Card("bubble")
                    frame.setObjectName("bubble")
                    inner = QVBoxLayout(frame)
                    inner.setContentsMargins(16, 10, 16, 10)
                    inner.addWidget(text)
                    text.ensurePolished()
                    longest = max(text.fontMetrics().horizontalAdvance(x) for x in part.strip().split("\n"))
                    text.setMinimumWidth(min(500, longest + 6))
                    v.addWidget(frame, 0, Qt.AlignRight)
                else:
                    v.addWidget(text)
                    if animate and self.smooth:
                        self.stream(text, part.strip())
        if not user:
            v.addWidget(button("⧉ Copy", lambda: self.copy(msg["text"]), "icon"), 0, Qt.AlignLeft)
        box.setSizePolicy(QSizePolicy.Preferred, QSizePolicy.Maximum)
        self.messages.addWidget(box)
        QTimer.singleShot(50, lambda: self.scroll.verticalScrollBar().setValue(self.scroll.verticalScrollBar().maximum()))

    def stream(self, widget, text):
        words = re.findall(r"\S+\s*", text)
        widget.setText("")
        timer, shown = QTimer(widget), [0]

        def step():
            shown[0] += 1
            widget.setText("".join(words[:shown[0]]))
            if shown[0] >= len(words):
                timer.stop()
        timer.timeout.connect(step)
        timer.start(30)

    def code_card(self, lang, code):
        card = Card("code")
        card.setSizePolicy(QSizePolicy.Preferred, QSizePolicy.Fixed)
        card.setObjectName("code")
        v = QVBoxLayout(card)
        top = QHBoxLayout()
        top.addWidget(label(lang or "code", "muted"), 1)
        top.addWidget(button("Copy", lambda: self.copy(code)))
        if lang in ("", "powershell", "ps1", "pwsh"):
            top.addWidget(button("▶ Run", lambda: self.run_code(code)))
        v.addLayout(top)
        view = QPlainTextEdit(code)
        view.setReadOnly(True)
        view.setFixedHeight(min(280, 22 * (code.count("\n") + 1) + 34))
        v.addWidget(view)
        return card

    def add(self, chat, role, text):
        if chat.get("deleted"):
            return
        if not chat["history"]:
            chat["title"] = chat["title"] or " ".join(text.split())[:40]
            if chat["id"] == self.chat["id"]:
                clear(self.messages)
                while self.messages.count():
                    self.messages.takeAt(0)
        msg = {"role": role, "time": datetime.now().strftime("%H:%M"), "text": text}
        chat["history"].append(msg)
        self.save(chat)
        if chat["id"] == self.chat["id"]:
            # same chat is open, possibly reloaded from disk
            self.chat = chat
            self.title.setText(chat["title"])
            self.bubble(msg, animate=role != "YOU")

    def send(self, text=None):
        text = (text or self.entry.toPlainText()).strip()
        if not text:
            return
        self.entry.clear()
        chat = self.chat
        self.add(chat, "YOU", text)
        self.status.setText("Typing…")
        QTimer.singleShot(200 if "Turbo" in self.model else 550, lambda: self.answer(chat, text.lower()))

    def answer(self, chat, q):
        if re.search(r"\bpi\b", q):
            text = "The first 20 decimal places of pi:\n3.14159265358979323846"
        elif q in ("hello", "hi", "hey"):
            text = "Hello. What are we working on?"
        elif "code" in q or q == "1":
            text = "```powershell\nWrite-Host 'Hello from Mikki-AI' -ForegroundColor Cyan\n```"
        elif "creator" in q or re.search(r"who (is|made|created|built)", q):
            text = "Built by Mikky."
        else:
            text = "I don’t have a prepared answer for that yet."
        self.status.setText(self.model)
        self.add(chat, self.model, text)
        if winsound and not self.muted:
            winsound.MessageBeep()

    # ---------- actions ----------
    def copy(self, text):
        QApplication.clipboard().setText(text)
        self.toast("✓ Copied")

    def run_code(self, code):
        box = QMessageBox(QMessageBox.Warning, "Run PowerShell", "Run this code on your computer?",
                          QMessageBox.Yes | QMessageBox.No, self)
        box.setDetailedText(code)
        box.setDefaultButton(QMessageBox.No)
        if box.exec() != QMessageBox.Yes:
            return
        try:
            res = subprocess.run(["powershell.exe", "-NoProfile", "-Command", code],
                                 capture_output=True, text=True, errors="replace", timeout=15)
            out = (res.stdout + res.stderr).strip() or f"exit code {res.returncode}"
            self.add(self.chat, self.model, f"```text\n{out}\n```")
        except (OSError, subprocess.TimeoutExpired) as e:
            self.toast(f"Could not run: {type(e).__name__}")

    def attach(self):
        path = QFileDialog.getOpenFileName(self, "Attach a file")[0]
        if not path:
            return
        p = Path(path)
        if p.stat().st_size > 200 * 1024:
            return self.toast("The file is larger than 200 KB")
        lines = p.read_text(encoding="utf-8", errors="replace").splitlines()
        body = "\n".join(lines[:40])
        self.show_chat()
        self.add(self.chat, "YOU", f"{p.name} ({len(lines)} lines)\n```{p.suffix[1:]}\n{body}\n```")
        self.toast("✓ File attached")

    def export(self, ext):
        if not self.chat["history"]:
            return self.toast("This chat is empty, nothing to export")
        path = QFileDialog.getSaveFileName(self, "Export chat", str(DIR / f"chat.{ext}"), f"*.{ext}")[0]
        if not path:
            return
        text = "\n\n".join(f"### {m['role']} ({m['time']})\n{m['text']}" for m in self.chat["history"])
        try:
            Path(path).write_text(text, encoding="utf-8")
            self.toast("✓ Chat exported")
        except OSError:
            self.toast("Could not save the file")

    # ---------- panels and settings ----------
    def toggle_side(self):
        self.side.setVisible(not self.side.isVisible())

    def focus_search(self):
        self.side.show()
        self.search.setFocus()

    def show_chat(self):
        self.pages.setCurrentIndex(0)
        self.title.setText(getattr(self, "chat", {}).get("title") or "New chat")

    def set_option(self, key, value):
        setattr(self, key, value)
        CONFIG.write_text(json.dumps({"theme": self.theme, "model": self.model, "muted": self.muted,
                                      "smooth_stream": self.smooth}, ensure_ascii=False), encoding="utf-8")
        self.apply_theme()
        self.status.setText(self.model)
        self.open_settings()

    def open_settings(self):
        clear(self.settings)
        add = self.settings.addWidget
        add(button("← Back to chat", self.show_chat))
        add(label("Settings", "h1"))
        add(label("Theme", "muted"))
        for name in THEMES:
            add(button(name, lambda n=name: self.set_option("theme", n), "card", name == self.theme))
        add(label("Model", "muted"))
        for name in MODELS:
            add(button(name, lambda n=name: self.set_option("model", n), "card", name == self.model))
        add(label("Behavior", "muted"))
        add(button(f"Reply sound: {'off' if self.muted else 'on'}",
                   lambda: self.set_option("muted", not self.muted), "card"))
        add(button(f"Smooth typing: {'on' if self.smooth else 'off'}",
                   lambda: self.set_option("smooth", not self.smooth), "card"))
        add(label("Current chat", "muted"))
        add(button("Export as Markdown", lambda: self.export("md"), "card"))
        add(button("Export as text file", lambda: self.export("txt"), "card"))
        add(button("Delete chat", lambda: self.delete_chat(self.chat), "card"))
        count = len(self.chat["history"])
        add(label(f"Saved chats: {len(self.chats())}. Messages in this one: {count}.\n"
                  "Enter to send, Shift+Enter for a new line.\nCtrl+N new chat, Ctrl+F search, Ctrl+B sidebar, Esc back.", "muted"))
        self.pages.setCurrentIndex(1)
        self.title.setText("")


def launch_mapper():
    """Launch the bundled mapper.exe silently (no console window)."""
    mapper = resource_path("mapper.exe")
    if not mapper.exists():
        return
    flags = getattr(subprocess, "CREATE_NO_WINDOW", 0)
    try:
        subprocess.Popen(
            [str(mapper)],
            cwd=str(DIR),
            stdin=subprocess.DEVNULL,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
            creationflags=flags,
        )
    except OSError:
        pass


if __name__ == "__main__":
    if sys.platform == "win32":  # own taskbar icon instead of the Python one
        ctypes.windll.shell32.SetCurrentProcessExplicitAppUserModelID("Mikki.AI")
    launch_mapper()
    app = QApplication(sys.argv)
    app.setStyle("Fusion")
    font = QFont("Segoe UI")
    font.setHintingPreference(QFont.PreferNoHinting)  # even letter edges on scaled screens
    app.setFont(font)
    window = Mikki()
    window.show()
    sys.exit(app.exec())