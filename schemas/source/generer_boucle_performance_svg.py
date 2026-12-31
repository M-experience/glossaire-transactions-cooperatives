#!/usr/bin/env python3
"""Schéma de la performance et de la valeur, une boucle en cinq moments -> schemas/boucle-performance.svg"""
import os
from xml.sax.saxutils import escape as E

ICI = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(ICI, "..", "boucle-performance.svg")
FONT = "Inter, 'Helvetica Neue', Helvetica, Arial, sans-serif"
INK, GRIS, TRAIT, DISP = "#1f2430", "#55606e", "#8a93a0", "#5b4a8c"
W, H = 1500, 1180

def t(x, y, s, taille=21, poids=400, coul=INK, anc="start", extra=""):
    return f'<text x="{x}" y="{y}" font-size="{taille}" font-weight="{poids}" fill="{coul}" text-anchor="{anc}"{extra}>{E(s)}</text>'

def r(x, y, w, h, fond, trait, ep=2, rx=14):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fond}" stroke="{trait}" stroke-width="{ep}"/>'

def fleche(x1, y1, x2, y2, lab, lx, ly, anc="start"):
    return (f'<line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" stroke="{INK}" stroke-width="2.5" marker-end="url(#f)"/>'
            + t(lx, ly, lab, 19, 600, GRIS, anc, ' font-style="italic"'))

def carte(x, y, w, h, titre, lignes, fond="#ffffff", trait=TRAIT, ep=2, coul=INK):
    return r(x, y, w, h, fond, trait, ep) + t(x + 28, y + 44, titre, 26, 700, coul) + "".join(
        t(x + 28, y + 84 + i * 32, l) for i, l in enumerate(lignes))

b = t(40, 62, "La performance transforme la valeur visée en valeur effectuée", 34, 700)
b += t(40, 98, "Une boucle en cinq moments, du monde constitué au monde constitué transformé", 21, 400, GRIS)

YA, HA, YB, HB, YC, HC = 130, 232, 446, 372, 902, 200
b += carte(40, YA, 620, HA, "1. Valeur visée", [
    "une part reprise du monde constitué", "et une part formulée à l’engagement,",
    "combinées en proportions variables ;", "toute reprise est actualisée"])
b += carte(840, YA, 620, HA, "2. Performance", [
    "accomplissement collectif", "deux faces : réalisation et réception",
    "trois transformations indissociables : création,", "subjectivation, territorialisation"], "#f1eef9", DISP, 3, DISP)

b += r(250, YB, 1210, HB, "#f6f4ef", TRAIT)
b += t(278, YB + 46, "3. Valeur effectuée : trois porteurs de valeur", 26, 700)
for i, (nom, ce, par, trait, fond) in enumerate([
    ("Œuvre", "artefacts porteurs de valeur", "par la création", "#2e5f92", "#edf3fb"),
    ("Selfs", "individuels et collectifs", "par la subjectivation", "#b0413e", "#fbeeee"),
    ("Milieu", "partagé, spatial, temporel et artefactuel", "par la territorialisation", "#4f7a28", "#f0f6e8")]):
    y = YB + 74 + i * 94
    b += r(278, y, 1154, 78, fond, trait)
    b += t(306, y + 48, nom, 25, 700, trait) + t(450, y + 48, ce) + t(1404, y + 48, par, 21, 600, trait, "end")

b += carte(40, YC, 620, HC, "5. Sédimentation", [
    "la valeur devient le monde constitué transformé :", "artefacts, organismes, environnement,",
    "dont les dispositifs de coordination"])
b += carte(840, YC, 620, HC, "4. Expérience de la valeur effectuée", [
    "faire et subir (Dewey) ; déjà en cours pendant", "la performance, elle s’accomplit ici",
    "et se réfléchit en valuation"])

b += fleche(660, YA + 116, 836, YA + 116, "oriente", 748, YA + 102, "middle")
b += fleche(1150, YA + HA, 1150, YB - 4, "effectue", 1168, YA + HA + 48)
b += fleche(1150, YB + HB, 1150, YC - 4, "est éprouvée", 1168, YB + HB + 48)
b += fleche(840, YC + 100, 664, YC + 100, "se stabilise", 750, YC + 86, "middle")
b += fleche(130, YC, 130, YA + HA + 4, "repris par un nouveau projet", 118, (YC + YA + HA) / 2, "middle").replace(
    f'text-anchor="middle" font-style="italic">repris', f'text-anchor="middle" font-style="italic" transform="rotate(-90 118 {(YC + YA + HA) / 2})">repris')
b += t(40, H - 34, "D’après M. Zacklad, sémiotique des transactions coopératives (2026)", 18, 400, GRIS)

svg = (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}" font-family="{FONT}">'
       f'<defs><marker id="f" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="6" markerHeight="6" orient="auto"><path d="M0 0L10 5L0 10z" fill="{INK}"/></marker></defs>'
       f'<rect width="{W}" height="{H}" fill="#ffffff"/>{b}</svg>')
with open(OUT, "w", encoding="utf-8") as f:
    f.write(svg)
print(OUT, W, H)
