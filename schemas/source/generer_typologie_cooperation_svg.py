#!/usr/bin/env python3
"""Typologie de la coopération : transformations, logiques de la valeur, régimes -> schemas/typologie-cooperation.svg"""
import os, sys
from xml.sax.saxutils import escape

W = 1100
M = 30
FONT = "Inter, 'Helvetica Neue', Helvetica, Arial, sans-serif"
INK = "#1f2430"
GREY = "#55606e"
out = []


def wrap(text, size, width, bold=False):
    cw = size * (0.56 if bold else 0.52)
    maxc = max(1, int(width / cw))
    words, lines, cur = text.split(' '), [], ""
    for w in words:
        t = (cur + " " + w).strip()
        if len(t) <= maxc:
            cur = t
        else:
            lines.append(cur)
            cur = w
    if cur:
        lines.append(cur)
    return lines


def text(x, y, s, size, weight=400, fill=INK, anchor="start", italic=False, ls=None):
    a = f' font-style="italic"' if italic else ""
    l = f' letter-spacing="{ls}"' if ls else ""
    out.append(f'<text x="{x}" y="{y}" font-size="{size}" font-weight="{weight}" fill="{fill}" text-anchor="{anchor}"{a}{l}>{escape(s)}</text>')


def block(x, y, s, size, width, weight=400, fill=INK, anchor="start", italic=False, lh=1.3):
    lines = wrap(s, size, width, bold=weight >= 600)
    for i, ln in enumerate(lines):
        text(x, y + i * size * lh, ln, size, weight, fill, anchor, italic)
    return len(lines) * size * lh


def rect(x, y, w, h, fill, stroke, sw=2, rx=14):
    out.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}" stroke="{stroke}" stroke-width="{sw}"/>')



dims = [
    dict(tag="SÉMIOSE PERFORMATIVE · CE QUE LA COOPÉRATION PRODUIT", name="Transformations constitutives de la coopération", crit="Toujours présentes ensemble, elles portent la valeur effectuée",
         col="#2f7a6b", bg="#eaf5f2", card="#cde8e1",
         modes=[("Poïétique", "l’œuvre", "par la création", "artefacts porteurs de valeur"),
                ("Subjectivante", "les selfs", "par la subjectivation", "compétences, identités, reconnaissance"),
                ("Territorialisante", "le milieu", "par la territorialisation", "monde propre, habité et rendu intelligible")],
         foot=("Monde constitué", "une fois sédimentée, la valeur effectuée devient le monde dont partent les coopérations suivantes")),
    dict(tag="NATURE DE LA VISÉE · TRANSVERSALES AUX TROIS TRANSFORMATIONS", name="Logiques de la valeur", crit="Critère : la nature de la visée ; une coopération se décrit par sa dominante",
         col="#8a5a14", bg="#fbf3e6", card="#f1dfc0",
         modes=[("Immanente", "valeur en acte", "la valeur est recherchée dans l’accomplissement même", "rationalité par l’accomplissement"),
                ("Projective", "valeur attendue", "la valeur est anticipée dans un résultat attendu", "rationalité par la finalité"),
                ("Exploratoire", "valeur émergente", "la valeur se précise au fil des réalisations intermédiaires", "rationalité par l’enquête")],
         foot=("Formes propres à chaque transformation", "Œuvre\u00a0:\u00a0par le procédé, par la spécification, par l’esquisse. Selfs\u00a0:\u00a0par l’incorporation, par la qualification, par la reconnaissance. Milieu\u00a0:\u00a0par la convention, par l’aménagement, par le façonnement (le milieu prend forme chemin faisant).")),
    dict(tag="RAPPORT ENTRE LES VALEURS VISÉES", name="Régimes de coopération", crit="Critère des régimes : convergence ou rivalité des valeurs visées",
         col="#5b4a8c", bg="#f2effa", card="#e0d9f2",
         modes=[("Contributif", "une valeur partagée", "convergence vers une œuvre commune", "rédiger un rapport à plusieurs"),
                ("Concurrentiel", "des valeurs rivales", "sur une valeur rare, selon des règles partagées", "deux agences sur un appel d’offres"),
                ("Antagoniste", "des valeurs opposées", "l’interaction continue par des artefacts communs", "négociation salariale tendue")],
         foot=("Variable transversale", "coopérer ne veut pas dire s’entendre")),
]

y = 58
text(M, y, "La typologie de la coopération", 30, 700)
y += 40
text(M, y, "Trois transformations, trois logiques de la valeur, trois régimes", 20, 400, GREY)
y += 24
deflines = wrap("Performance collective par laquelle des partenaires, partant du monde constitué, produisent de manière indissociable des œuvres, des selfs et un milieu", 20, W - 2 * M - 40, bold=True)
bh = len(deflines) * 26 + 24
rect(M, y, W - 2 * M, bh, "#efece6", "none", 0, 10)
for i, ln in enumerate(deflines):
    text(W / 2, y + 32 + i * 26, ln, 20, 600, GREY, "middle")
y += bh + 30

gap = 14
cw = (W - 2 * M - 2 * 20 - 2 * gap) / 3
for d in dims:
    top = y
    card_h = 0
    for (n, g, x2, e) in d["modes"]:
        h = 20 + len(wrap(n, 23, cw - 20, True)) * 29 + len(wrap(g, 18, cw - 20)) * 23 + 8 + len(wrap(x2, 18, cw - 20)) * 23 + 8 + len(wrap(e, 17, cw - 20)) * 22 + 16
        card_h = max(card_h, h)
    foot_lines = wrap(d["foot"][1], 18, W - 2 * M - 40)
    H = 30 + 38 + 30 + 18 + card_h + 20 + 34 + len(foot_lines) * 24 + 22
    rect(M, top, W - 2 * M, H, d["bg"], d["col"], 2, 16)
    yy = top + 32
    text(M + 20, yy, d["tag"], 15, 700, d["col"], ls="1.5")
    yy += 38
    text(M + 20, yy, d["name"], 28, 700, d["col"])
    yy += 30
    text(M + 20, yy, d["crit"], 18, 400, GREY)
    yy += 18
    for i, (n, g, x2, e) in enumerate(d["modes"]):
        x = M + 20 + i * (cw + gap)
        rect(x, yy, cw, card_h, "#ffffff", d["card"], 2, 12)
        cy = yy + 34
        for ln in wrap(n, 23, cw - 20, True):
            text(x + cw / 2, cy, ln, 23, 700, INK, "middle"); cy += 29
        for ln in wrap(g, 18, cw - 20):
            text(x + cw / 2, cy, ln, 18, 600, d["col"], "middle", italic=True); cy += 23
        cy += 8
        for ln in wrap(x2, 18, cw - 20):
            text(x + cw / 2, cy, ln, 18, 400, INK, "middle"); cy += 23
        cy += 8
        for ln in wrap(e, 17, cw - 20):
            text(x + cw / 2, cy, ln, 17, 400, GREY, "middle", italic=True); cy += 22
    yy += card_h + 20
    out.append(f'<line x1="{M+20}" y1="{yy}" x2="{W-M-20}" y2="{yy}" stroke="{d["col"]}" stroke-width="1" stroke-dasharray="4 4"/>')
    yy += 34
    text(M + 20, yy, d["foot"][0], 20, 700, d["col"])
    yy += 26
    for ln in foot_lines:
        text(M + 20, yy, ln, 18, 400, GREY); yy += 24
    y = top + H + 22

y += 6
y += block(M, y, "Les trois transformations sont présentes dans toute coopération ; la logique de la valeur et le régime varient d’une coopération à l’autre.", 18, W - 2 * M, 400, INK)
y += 10
text(M, y, "D’après M. Zacklad, sémiotique des transactions coopératives (2026)", 16, 400, GREY)
H = y + 26
svg = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {int(H)}" width="{W}" height="{int(H)}" font-family="{FONT}"><rect width="{W}" height="{int(H)}" fill="#ffffff"/>' + "".join(out) + "</svg>"
open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "typologie-cooperation.svg"), "w", encoding="utf8").write(svg)
