#!/usr/bin/env python3
"""make_jobs.py <raw root> <out root> [locale...] -> writes <out root>/jobs.json for render."""
import json, sys, os
HERE = os.path.dirname(os.path.abspath(__file__))
H = json.load(open(HERE + "/headlines.json"))
SLOTS = ["add", "charts", "budget", "list", "calendar"]
LOCALES = {"pt-BR":"pt","en-US":"en","es-ES":"es","es-MX":"es","fr-FR":"fr","de-DE":"de","it":"it","ja":"ja","ko":"ko","zh-Hans":"zh","ar-SA":"ar","id":"id","tr":"tr"}
raw, out = sys.argv[1], sys.argv[2]
jobs = []
for loc in (sys.argv[3:] or list(LOCALES)):
    lang = LOCALES[loc]
    os.makedirs(f"{out}/{loc}", exist_ok=True)
    for i, name in enumerate(SLOTS):
        l1, l2 = H[lang][i]
        jobs.append({"window": f"{raw}/{lang}/{name}.png", "out": f"{out}/{loc}/0{i+1}.png", "l1": l1, "l2": l2, "lang": loc})
json.dump(jobs, open(out + "/jobs.json", "w"), ensure_ascii=False)
