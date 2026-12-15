#!/usr/bin/env python3
"""Turn a pokemon-colorscripts ANSI file into a transparent PNG sprite."""
import re, sys
from PIL import Image

def xterm256(n):
    if n < 16:
        base = [(0,0,0),(128,0,0),(0,128,0),(128,128,0),(0,0,128),(128,0,128),(0,128,128),(192,192,192),
                (128,128,128),(255,0,0),(0,255,0),(255,255,0),(0,0,255),(255,0,255),(0,255,255),(255,255,255)]
        return base[n]
    if n < 232:
        n -= 16
        lv = [0, 95, 135, 175, 215, 255]
        return (lv[n // 36], lv[(n // 6) % 6], lv[n % 6])
    v = 8 + (n - 232) * 10
    return (v, v, v)

def parse(text):
    rows, fg, bg = [], None, None
    for line in text.split("\n"):
        top, bot = [], []
        for tok in re.split(r"(\x1b\[[0-9;]*m)", line):
            if tok.startswith("\x1b["):
                p = [int(x) if x else 0 for x in tok[2:-1].split(";")]
                i = 0
                while i < len(p):
                    c = p[i]
                    if c == 0: fg = bg = None
                    elif c == 39: fg = None
                    elif c == 49: bg = None
                    elif c in (38, 48) and i + 1 < len(p):
                        if p[i+1] == 2 and i + 4 < len(p):
                            col = tuple(p[i+2:i+5]); i += 4
                        elif p[i+1] == 5 and i + 2 < len(p):
                            col = xterm256(p[i+2]); i += 2
                        else:
                            col = None
                        if c == 38: fg = col
                        else: bg = col
                    i += 1
                continue
            for ch in tok:
                if ch == "\u2580": t, b = fg, bg
                elif ch == "\u2584": t, b = bg, fg
                elif ch == "\u2588": t, b = fg, fg
                else: t, b = bg, bg
                top.append(t); bot.append(b)
        rows += [top, bot]
    return rows

def main():
    src, out = sys.argv[1], sys.argv[2]
    scale = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    rows = parse(open(src, encoding="utf-8").read())
    w = max((len(r) for r in rows), default=0)
    img = Image.new("RGBA", (w, len(rows)), (0, 0, 0, 0))
    for y, r in enumerate(rows):
        for x, c in enumerate(r):
            if c: img.putpixel((x, y), (*c, 255))
    box = img.getbbox()
    if not box:
        sys.exit("No coloured pixels found - is this a colorscript file?")
    img = img.crop(box)
    img = img.resize((img.width * scale, img.height * scale), Image.NEAREST)
    img.save(out)
    print(f"Saved {out} ({img.width}x{img.height})")

main()
