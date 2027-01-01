#!/usr/bin/env python3
"""Draws the opening of c01-boss-your-agents: one red agent, then a desktop that fills up beat by beat, then a backlog
chart. Run it as `python3 pieces/diagrams/draw-opening.py pieces/diagrams/opening`; it writes beat-1.svg to beat-6.svg
and who-is-boss.svg, the question card over the same agent, subdued.
The branch names are those of build-commercial-demo.sh's `before` state. Every other word on the desktop is invented."""
import random, sys, os
out = sys.argv[1]
W, H = 1690, 950
INK, PAPER, PLUM, GREEN, YELLOW, RED = '#1C1D1F', '#F1F1EC', '#663D80', '#5FD295', '#F8CA4D', '#CF253E'
BLUE, ORANGE, CYAN, DARK, GREY = '#2F6FDB', '#F08A24', '#19A3B3', '#212326', '#5D6066'
SANS, MONO = 'DejaVu Sans', 'DejaVu Sans Mono'
rnd = random.Random(7)

def t(x, y, s, size=22, fill=INK, bold=False, mono=False, anchor='start'):
    s = s.replace('&', '&amp;').replace('<', '&lt;')
    return (f'<text x="{x}" y="{y}" font-family="{MONO if mono else SANS}" font-size="{size}" fill="{fill}" '
            f'text-anchor="{anchor}"{" font-weight=\"bold\"" if bold else ""}>{s}</text>')
def r(x, y, w, h, fill, rx=0, stroke=None, sw=2, op=1):
    st = f' stroke="{stroke}" stroke-width="{sw}"' if stroke else ''
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}"{st} opacity="{op}"/>'
def g(body, x=0, y=0, rot=0, cx=0, cy=0):
    return f'<g transform="translate({x} {y}) rotate({rot} {cx} {cy})">{"".join(body)}</g>'
def window(w, h, title, body, bar=INK, ground='#FFFFFF', tcol='#FFFFFF'):
    return [r(6, 8, w, h, INK, 14, op=0.18), r(0, 0, w, h, ground, 14, stroke=INK),
            f'<path d="M0 44 V14 A14 14 0 0 1 14 0 H{w-14} A14 14 0 0 1 {w} 14 V44 Z" fill="{bar}"/>',
            *(f'<circle cx="{24+i*24}" cy="22" r="7" fill="{c}"/>' for i, c in enumerate((RED, YELLOW, GREEN))),
            t(100, 30, title, 20, tcol, bold=True), *body]
def bot(x, y, s, col):
    return [r(x, y, s, s, col, s*0.25), f'<circle cx="{x+s*0.32}" cy="{y+s*0.45}" r="{s*0.1}" fill="#FFF"/>',
            f'<circle cx="{x+s*0.68}" cy="{y+s*0.45}" r="{s*0.1}" fill="#FFF"/>',
            f'<rect x="{x+s*0.46}" y="{y-s*0.18}" width="{s*0.08}" height="{s*0.2}" fill="{col}"/>',
            f'<circle cx="{x+s*0.5}" cy="{y-s*0.2}" r="{s*0.09}" fill="{col}"/>']

def base():
    b = [r(0, 0, W, H, PAPER), r(0, 0, W, 40, INK), t(20, 28, 'weather-station', 20, PAPER, bold=True),
         t(W-20, 28, 'Sun 23:47', 20, PAPER, anchor='end')]
    return b
def dock(badges):
    cols = [BLUE, ORANGE, PLUM, CYAN, GREEN, RED]
    b = [r(W/2-260, H-92, 520, 78, '#FFFFFF', 22, stroke=INK)]
    for i, c in enumerate(cols):
        x = W/2-236+i*82
        b += bot(x, H-80, 54, c)
        if badges and i < len(badges) and badges[i]:
            b += [f'<circle cx="{x+54}" cy="{H-80}" r="17" fill="{RED}" stroke="#FFF" stroke-width="3"/>',
                  t(x+54, H-73, str(badges[i]), 18, '#FFF', bold=True, anchor='middle')]
    return b
def toasts():
    items = [(BLUE, 'Agent 3 is waiting for you', 'Approve 41 changed files?'),
             (ORANGE, 'Agent 5 has finished', 'Review needed before merge'),
             (PLUM, 'Agent 2 has a question', 'Which approach: A, B or C?'),
             (CYAN, 'Agent 7 is waiting for you', 'May I run the migration?'),
             (GREEN, 'Agent 1 has finished', '3 new branches pushed')]
    b = []
    for i, (c, a, m) in enumerate(items):
        y = 70 + i*128
        b += [r(1156, y+6, 510, 112, INK, 16, op=0.18), r(1150, y, 510, 112, '#FFFFFF', 16, stroke=INK),
              *bot(1172, y+30, 58, c), t(1250, y+48, a, 24, INK, bold=True), t(1250, y+84, m, 22, GREY),
              f'<circle cx="1640" cy="{y+20}" r="9" fill="{RED}"/>']
    return b
def prompts():
    chat = []
    for i, (me, s) in enumerate([(0, 'Shall I proceed?'), (1, 'yes'), (0, 'Done. Also refactored the store.'), (1, 'wait, why?'),
                                 (0, 'Shall I continue?'), (0, 'Shall I continue?')]):
        w = 60 + len(s)*12.5; x = 470-w-20 if me else 20
        chat += [r(x, 62+i*56, w, 44, BLUE if me else '#E4E4DD', 20), t(x+18, 92+i*56, s, 20, '#FFF' if me else INK)]
    proj = []
    names = ['station', 'gateway', 'dash', 'side-gig', 'old-app', 'blog', 'tools', 'client-x', 'ideas']
    for i, n in enumerate(names):
        x, y = 24+(i % 3)*118, 66+(i//3)*104; c = [YELLOW, ORANGE, CYAN, GREEN, PLUM, BLUE][i % 6]
        proj += [f'<path d="M{x} {y+12} h34 l10 10 h46 v50 h-90 z" fill="{c}" stroke="{INK}" stroke-width="2"/>',
                 t(x+45, y+94, n, 16, INK, anchor='middle')]
    todo = [r(0, 0, 330, 330, YELLOW, 4, stroke=INK), t(20, 44, 'Productivity', 26, INK, bold=True)]
    for i, s in enumerate(['Ship faster', 'Clear review queue', 'Try the new model', 'Rewrite the prompts', 'Daily AI report', '…and 23 more']):
        todo += [r(22, 66+i*42, 24, 24, 'none', 4, stroke=INK), t(58, 86+i*42, s, 20, INK)]
    return [g(window(490, 410, 'Prompts', chat, bar=BLUE), 40, 70, -2),
            g(window(380, 390, 'Projects', proj, bar=ORANGE), 560, 110, 2.5),
            g(todo, 330, 490, -4), ]
def sessions():
    b = []
    stat = [(GREEN, 'running'), (YELLOW, 'waiting for you'), (GREEN, 'running'), (RED, 'failed: retrying'),
            (YELLOW, 'waiting for you'), (GREEN, 'running'), (YELLOW, 'approve? [y/n]'), (GREEN, 'running')]
    pal = ['#7FD4A8', '#F8CA4D', '#8FB7FF', '#C8A6DD', '#E6E6E3', '#EC6A7A', '#6FD3DD']
    for i, (c, s) in enumerate(stat):
        body = []
        for j in range(8):
            x = 18
            for k in range(rnd.randint(2, 4)):
                w = rnd.randint(30, 110)
                if x + w > 350: break
                body.append(r(x, 60+j*20, w, 9, rnd.choice(pal), 3)); x += w+10
        body += [f'<circle cx="26" cy="234" r="8" fill="{c}"/>', t(44, 241, s, 19, '#FFF', mono=True)]
        x = 60+(i % 4)*402+rnd.randint(-22, 22); y = 110+(i//4)*330+rnd.randint(-26, 26)
        b.append(g(window(370, 260, f'session {i+1}', body, bar='#3A3D42', ground=DARK), x, y, rnd.uniform(-4, 4), 185, 130))
    return b
def branches():
    names = ['agent/store-migration', 'agent/lora-retry', 'agent/lora-retry-2', 'agent/dashboard-charts', 'agent/dashboard-charts-fix',
             'agent/battery-curve', 'agent/fix-flaky-uplink-test', 'agent/sleep-schedule', 'agent/refactor-readings',
             'agent/readings-api-v2', 'agent/tmp-debug-crc', 'agent/store-vacuum']
    cols = [PLUM, BLUE, CYAN, ORANGE, RED, '#1E6B3C']
    spots = [(70, 60), (640, 52), (1120, 300), (300, 372), (820, 396), (1240, 640), (40, 700), (520, 742), (930, 690), (1180, 90), (400, 200), (760, 560)]
    b = []
    for i, (n, (x, y)) in enumerate(zip(names, spots)):
        w = 74+len(n)*15.2; c = cols[i % 6]
        b.append(g([r(5, 6, w, 50, INK, 25, op=0.25), r(0, 0, w, 50, c, 25, stroke='#FFF', sw=3),
                    f'<g stroke="#FFF" stroke-width="3.5" fill="none"><circle cx="26" cy="14" r="5"/><circle cx="26" cy="37" r="5"/>'
                    f'<circle cx="44" cy="21" r="5"/><path d="M26 19 V32 M44 26 Q44 32 31 34"/></g>',
                    t(60, 34, n, 24, '#FFF', bold=True, mono=True)], x, y+40, rnd.uniform(-9, 9), w/2, 25))
    return b
def diffs():
    b = []
    for n, (x, y, rot) in enumerate([(470, 150, -5), (560, 210, 3), (640, 120, -1.5)]):
        body = [t(660, 30, '63 files changed', 20, '#FFF', anchor='end')]
        for j in range(17):
            add = rnd.random() < 0.6; w = rnd.randint(160, 560)
            body += [r(0, 50+j*30, 680, 30, '#D9F5E5' if add else '#FBDCE0'),
                     t(14, 72+j*30, '+' if add else '−', 22, '#1E6B3C' if add else RED, bold=True, mono=True),
                     r(44, 60+j*30, w, 11, '#1E6B3C' if add else RED, 4, op=0.75)]
        if n == 2:
            body += [r(430, 500, 220, 62, '#1E6B3C', 12, stroke='#FFF', sw=3), t(540, 541, 'Approve', 28, '#FFF', bold=True, anchor='middle'),
                     f'<path d="M620 540 l0 46 l12 -11 l9 21 l9 -4 l-9 -20 l16 0 z" fill="#FFF" stroke="{INK}" stroke-width="2.5"/>']
        b.append(g(window(680, 580, 'changes', body, bar=INK), x, y, rot, 340, 290))
    for i in range(14):
        y = rnd.randint(80, 860); x = rnd.randint(0, 1300)
        b.append(r(x, y, rnd.randint(140, 380), 6, rnd.choice([GREEN, RED, '#1E6B3C']), 3, op=0.55))
    return b
def multiply():
    # A burn-down chart gone wrong: the plan falls to zero, the backlog turns up and bursts out of the chart.
    x0, y0, w, h = 300, 130, 1090, 700
    ax, ay, aw, ah = x0+110, y0+120, w-190, h-230
    plan = f'M{ax} {ay+40} L{ax+aw} {ay+ah}'
    q = lambda a, b: f'{ax+a*aw:.0f} {ay+b*ah:.0f}'
    act = f'M{ax} {ay+40} C{q(0.25, 0.31)} {q(0.42, 0.56)} {q(0.58, 0.40)} S{q(0.84, 0.16)} {q(0.93, 0.04)}'
    b = [r(0, 0, W, H, PAPER, op=0.8), r(x0+10, y0+12, w, h, INK, 18, op=0.2), r(x0, y0, w, h, '#FFFFFF', 18, stroke=INK, sw=3),
         t(x0+40, y0+70, 'Backlog', 44, INK, bold=True),
         *(f'<path d="M{ax} {ay+ah*k/4:.0f} H{ax+aw}" stroke="#D8D8D2" stroke-width="2"/>' for k in range(4)),
         f'<path d="M{ax} {ay} V{ay+ah} H{ax+aw}" stroke="{INK}" stroke-width="5" fill="none"/>',
         f'<path d="{plan}" stroke="#1E6B3C" stroke-width="8" stroke-dasharray="26 18" fill="none"/>',
         t(ax+aw-150, ay+ah-150, 'the plan', 34, '#1E6B3C', bold=True, anchor='end'),
         f'<path d="{act}" stroke="{RED}" stroke-width="10" stroke-linecap="round" fill="none"/>',
         t(ax+0.70*aw, ay+0.14*ah, 'the work', 34, RED, bold=True, anchor='end'),
         t(ax+aw/2, ay+ah+62, 'time', 28, GREY, anchor='middle')]
    return b

def ominous():
    # One red agent, larger than the page: its head runs off the bottom edge, and its lids slant down to the middle.
    x, y, s = W/2-520, 150, 1040
    return [r(0, 0, W, H, PAPER),
            f'<rect x="{W/2-34}" y="20" width="68" height="150" fill="{RED}"/>', f'<circle cx="{W/2}" cy="52" r="70" fill="{RED}"/>',
            r(x, y, s, s, RED, s*0.22),
            *(f'<circle cx="{cx}" cy="600" r="120" fill="#FFF"/><circle cx="{cx+d}" cy="628" r="46" fill="{INK}"/>'
              for cx, d in ((W/2-230, 34), (W/2+230, -34))),
            f'<path d="M{W/2-400} 420 L{W/2-70} 560 L{W/2-70} 470 L{W/2-400} 400 Z" fill="{RED}"/>',
            f'<path d="M{W/2+400} 420 L{W/2+70} 560 L{W/2+70} 470 L{W/2+400} 400 Z" fill="{RED}"/>',
            f'<path d="M{W/2-420} 452 L{W/2-60} 590" stroke="{INK}" stroke-width="30" stroke-linecap="round"/>',
            f'<path d="M{W/2+420} 452 L{W/2+60} 590" stroke="{INK}" stroke-width="30" stroke-linecap="round"/>']

L = [toasts(), prompts(), sessions(), branches(), diffs(), multiply()]
badges = [[3, 0, 1, 0, 2, 0], [9, 2, 4, 1, 6, 0], [17, 8, 12, 5, 9, 3], [24, 12, 19, 8, 14, 7], [41, 26, 33, 17, 28, 12], [41, 26, 33, 17, 28, 12]]
for n in range(1, 7):
    order = [L[1], L[2], L[3], L[4]][:max(0, n-1)] if n < 6 else [L[1], L[2], L[3], L[4]]
    body = base() + [x for layer in order for x in layer]
    if n == 1: body = ominous()
    else: body = base() + [f'<g opacity="0.28">'] + ominous()[1:] + ['</g>'] + [x for layer in order for x in layer]
    if n == 2: body += L[0]
    if n > 1: body += dock(badges[n-1])
    if n == 6: body += L[5]
    open(os.path.join(out, f'beat-{n}.svg'), 'w').write(
        f'<?xml version="1.0" encoding="UTF-8"?>\n<!-- Beat {n} of the opening of c01-boss-your-agents; ../draw-opening.py writes it. -->\n'
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">' + ''.join(body) + '</svg>\n')

# The question card: the subdued agent alone, and the question centred across its forehead, above the brows.
open(os.path.join(out, 'who-is-boss.svg'), 'w').write(
    f'<?xml version="1.0" encoding="UTF-8"?>\n<!-- The question card of c01-boss-your-agents; ../draw-opening.py writes it. -->\n'
    f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">' + r(0, 0, W, H, PAPER)
    + '<g opacity="0.28">' + ''.join(ominous()[1:]) + '</g>'
    + t(W/2, 350, "Who's the boss now?", 124, INK, bold=True, anchor='middle') + '</svg>\n')
