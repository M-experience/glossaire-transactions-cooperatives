#!/usr/bin/env python3
"""Schéma « Trois facettes caractérisent chaque pôle praxéologique »
-> schemas/source/semiose-praxeologique.svg (puis rendu en schemas/semiose-praxeologique.webp).

Rendu webp : ouvrir le SVG dans Chrome sans marge à 1344 px de large et faire une capture,
puis convertir en webp (qualité 92)."""
import os
from xml.sax.saxutils import escape as E

ICI = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(ICI, "semiose-praxeologique.svg")
FONT = "Inter, 'Helvetica Neue', Helvetica, Arial, sans-serif"
INK, GRIS = "#1f2430", "#5c6270"
VERT, VERT_F, VERT_T = "#3db68a", "#e4f4ef", "#1fa37a"
VIO, VIO_F = "#4b3ca5", "#eeecf8"
CELL = "#d5d5cc"
AUT_F = "#d3e3e6"
VAL, VAL_F = "#a3561f", "#f6e7d8"
FLECHE = "#c3c3b5"

W, H = 1344, 1150


def t(cx, cy, lignes, taille=20, poids=400, coul=INK, lh=1.4):
    if isinstance(lignes, str):
        lignes = [lignes]
    y0 = cy - (len(lignes) - 1) * taille * lh / 2 + taille * 0.36
    return "".join(
        f'<text x="{cx}" y="{y0 + i * taille * lh:.1f}" font-size="{taille}" font-weight="{poids}" '
        f'fill="{coul}" text-anchor="middle">{E(l)}</text>'
        for i, l in enumerate(lignes))


def r(x, y, w, h, fond, trait, rx=12, ep=1.6, pointille=False):
    d = ' stroke-dasharray="7 6"' if pointille else ""
    return (f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fond}" '
            f'stroke="{trait}" stroke-width="{ep}"{d}/>')


def fleche_h(x1, x2, y):
    return (f'<line x1="{x1}" y1="{y}" x2="{x2 - 8}" y2="{y}" stroke="{FLECHE}" stroke-width="2"/>'
            f'<polygon points="{x2 - 9},{y - 5} {x2 - 9},{y + 5} {x2},{y}" fill="{FLECHE}"/>')


def fleche_v2(x, y1, y2):
    return (f'<line x1="{x}" y1="{y1 + 9}" x2="{x}" y2="{y2 - 9}" stroke="{FLECHE}" stroke-width="2.5"/>'
            f'<polygon points="{x - 6},{y1 + 10} {x + 6},{y1 + 10} {x},{y1}" fill="{FLECHE}"/>'
            f'<polygon points="{x - 6},{y2 - 10} {x + 6},{y2 - 10} {x},{y2}" fill="{FLECHE}"/>')


COLS = [326, 651, 976]
CW = 296
LIGNES = [  # (y, h, facette, sous-titre, cellules)
    (241, 119, "Performative", "ce qui s’effectue", [
        ["valeur effectuée dans", "l’œuvre, les selfs", "et le milieu"],
        ["dispositifs d’accès,", "relationnel et", "cognitif"],
        ["patrimonialisation", "légitimée : self,", "patrimoine, territoire"]]),
    (383, 119, "Narrative", "positions et moments", [
        ["modes de coopération,", "cinq positions,", "moments du parcours"],
        ["distribution des", "positions : supervision,", "délégation, collégialité"],
        ["parcours du self", "collectif, positions", "fixées durablement"]]),
    (524, 119, "Cognitive", "les trois raisons", [
        ["habitudes, catégories", "et concepts produits", "par la coopération"],
        ["lecture : coordination", "sensible, typification,", "conceptualisation"],
        ["légitimité sensible,", "pratique ou", "conceptuelle"]]),
]

b = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}" '
     f'font-family="{FONT}"><rect width="{W}" height="{H}" fill="#ffffff"/>']
b.append(f'<text x="43" y="49" font-size="25" font-weight="600" fill="{INK}">'
         'Trois facettes caractérisent chaque pôle praxéologique</text>')

# Cadre de la sémiose praxéologique
b.append(r(298, 86, 1003, 856, VERT_F, VERT, rx=18, ep=2))
b.append(t(799, 123, "Sémiose praxéologique", 22, 600, VERT_T))
for x, nom in zip(COLS, ["Coopération", "Coordination", "Organisation"]):
    b.append(r(x, 156, CW, 63, "#ffffff", CELL))
    b.append(t(x + CW / 2, 187, nom, 22, 600))

# Facettes et cellules
for y, h, fac, sous, cells in LIGNES:
    b.append(r(43, y, 226, h, VIO_F, VIO, ep=2))
    b.append(t(156, y + h / 2 - 15, fac, 22, 600, VIO))
    b.append(t(156, y + h / 2 + 17, sous, 19, 400, VIO))
    b.append(fleche_h(270, 296, y + h / 2))
    for x, c in zip(COLS, cells):
        b.append(r(x, y, CW, h, "#ffffff", CELL))
        b.append(t(x + CW / 2, y + h / 2, c, 20))

# Gradients propres
y, h = 665, 92
b.append(r(43, y, 226, h, "#ffffff", CELL, pointille=True))
b.append(t(156, y + 31, "Gradients", 22, 600))
b.append(t(156, y + 63, "propres à chaque pôle", 19, 400, GRIS))
for x, c in zip(COLS, [["régime de", "coopération"], "couplage", "explicitation"]):
    b.append(r(x, y, CW, h, "#ffffff", CELL, pointille=True))
    b.append(t(x + CW / 2, y + h / 2, c, 20))

# Gradients transversaux
b.append(r(43, 778, 226, 142, "#ffffff", CELL, pointille=True))
b.append(t(156, 834, "Gradients", 22, 600))
b.append(t(156, 866, "transversaux", 19, 400, GRIS))
b.append(r(326, 778, 946, 64, AUT_F, VIO, ep=2))
b.append(t(799, 810, "Gradient d’autorité : traverse les trois pôles, légitimé par l’organisation", 20, 400, VIO))
b.append(r(326, 856, 946, 64, VAL_F, VAL, ep=2))
b.append(t(799, 888, "Gradient de valuation : traverse les trois pôles, de la valuation préalable à la valuation au bilan", 20, 400, VAL))

# Conversation
b.append(fleche_v2(799, 950, 1000))
b.append(r(623, 1004, 352, 92, "#ffffff", CELL, ep=2))
b.append(t(799, 1036, "Conversation", 22, 600))
b.append(t(799, 1069, "gestes et cadrage", 19, 400, GRIS))

b.append("</svg>")
with open(OUT, "w", encoding="utf-8") as f:
    f.write("".join(b))
print(OUT)
