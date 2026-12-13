"""Rebuilds ../design-drafts.html from the files in this folder. Run: python3 build.py"""
import json, re
from pathlib import Path

here = Path(__file__).resolve().parent
out = here.parent / 'design-drafts.html'
read = lambda p: p.read_text(encoding='utf-8')
js = lambda o: json.dumps(o, ensure_ascii=False).replace('<', '\\u003c')

# the fonts live only in the built file, so carry them over from there
fonts = ''.join(re.findall(r'@font-face\{[^}]*\}\n', read(out)))
assert fonts.count('@font-face') == 6, 'fonts missing: restore design-drafts.html from git first'

page = read(here / 'tpl.html')
for mark, text in {
    '/*FONTS*/': fonts,
    '__TEXTS__': js(json.loads(read(here / 'texts.json'))),
    '__LOGOS__': js({'lute': read(here.parents[2] / 'src/brand/logo.svg').strip()}),
    '__DATA__': read(here / 'data.js'),
    '__COVERS__': read(here / 'covers.js'),
    '__APP__': read(here / 'app.js'),
}.items():
    assert page.count(mark) == 1, mark
    page = page.replace(mark, text)
out.write_text(page, encoding='utf-8')
print(len(page) // 1024, 'KB')
