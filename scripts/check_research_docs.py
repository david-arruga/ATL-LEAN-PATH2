#!/usr/bin/env python3
"""Check reader navigation and source-map coverage; this does not run Lean."""
from __future__ import annotations

import json
import re
from collections import Counter
from pathlib import Path
from urllib.parse import unquote, urlsplit

from verify import scrub_lean

ROOT = Path(__file__).resolve().parents[1]
DOCS = (
    'README.md', 'CONTRIBUTING.md', 'CHANGELOG.md', 'Lean/README.md',
    'docs/README.md', 'docs/READING_GUIDE.md', 'docs/VERIFY.md',
    'docs/ARCHITECTURE.md', 'docs/MODULE_MAP.md', 'docs/MAIN_RESULT.md',
)


def visible_markdown(text: str) -> str:
    return re.sub(r'^```[^\n]*\n.*?^```\s*$', '', text, flags=re.M | re.S)


def heading_ids(text: str) -> set[str]:
    counts: Counter[str] = Counter()
    result: set[str] = set()
    for heading in re.findall(r'^#{1,6}\s+(.+?)\s*#*$', visible_markdown(text), re.M):
        slug = re.sub(r'[^\w\- ]', '', heading.lower()).replace(' ', '-')
        suffix = '' if counts[slug] == 0 else f'-{counts[slug]}'
        counts[slug] += 1
        result.add(slug + suffix)
    return result


def check_links(root: Path, relative: str, text: str) -> int:
    count = 0
    for raw in re.findall(r'\]\(([^\s)]+)\)', visible_markdown(text)):
        url = urlsplit(raw)
        if url.scheme or url.netloc:
            continue
        target = ((root / relative).parent / unquote(url.path)).resolve() if url.path else root / relative
        if not target.is_relative_to(root.resolve()) or not target.exists():
            raise ValueError(f'{relative}: missing or out-of-tree target {raw}')
        if url.fragment:
            if target.suffix != '.md' or unquote(url.fragment) not in heading_ids(target.read_text()):
                raise ValueError(f'{relative}: missing heading {raw}')
        count += 1
    return count


def module_imports(path: Path) -> list[str]:
    return [word for line in re.findall(r'^import\s+([^\n]+)', scrub_lean(path.read_text()), re.M)
            for word in line.split()]


def check_module_map(root: Path, text: str) -> int:
    sources = {f'Path2.{p.stem}': p for p in (root / 'Lean/Path2').glob('*.lean')}
    rows = re.findall(r'^\| \[`(Path2\.\w+)`\]\(([^)]+)\) \| (.*?) \| (.*?) \|$', text, re.M)
    names = [name for name, _, _, _ in rows]
    if Counter(names) != Counter(sources.keys()):
        raise ValueError('Module map must list every proof module exactly once')
    for name, link, imports, _ in rows:
        if (root / 'docs' / link).resolve() != sources[name].resolve():
            raise ValueError(f'Wrong source link for {name}')
        if re.findall(r'`([^`]+)`', imports) != module_imports(sources[name]):
            raise ValueError(f'Direct imports have changed for {name}')
    if Counter(module_imports(root / 'Lean/Path2.lean')) != Counter(sources.keys()):
        raise ValueError('Aggregate import must cover the proof modules exactly once')
    return len(sources)


def check_theorem_route(root: Path, expected: set[str]) -> int:
    text = (root / 'docs/READING_GUIDE.md').read_text()
    section = text.split('## 7. A short theorem route', 1)[1]
    names = re.findall(r'`([A-Za-z]+\.[A-Za-z0-9_]+)`', section)
    if not names or len(set(names)) != len(names):
        raise ValueError('The short theorem route is empty or duplicated')
    for name in names:
        module, declaration = name.split('.')
        source = scrub_lean((root / f'Lean/Path2/{module}.lean').read_text())
        if not re.search(r'\btheorem\s+' + re.escape(declaration) + r'\b', source):
            raise ValueError(f'Missing theorem-route declaration: {name}')
        if f'Path2.{name}' not in expected:
            raise ValueError(f'Theorem route is outside selected reports: {name}')
    return len(names)


def main() -> int:
    try:
        links = sum(check_links(ROOT, doc, (ROOT / doc).read_text()) for doc in DOCS)
        modules = check_module_map(ROOT, (ROOT / 'docs/MODULE_MAP.md').read_text())
        expected = set(json.loads((ROOT / 'docs/EXPECTED_AXIOMS.json').read_text()))
        route = check_theorem_route(ROOT, expected)
        version = json.loads((ROOT / 'VERSION.json').read_text())
        checkpoint = version['documentation_checkpoint']
        if f'checkpoint **{checkpoint}**' not in (ROOT / 'README.md').read_text():
            raise ValueError('README and VERSION documentation checkpoints differ')
        if version['selected_theorem_declarations'] != len(expected):
            raise ValueError('VERSION selected-report count differs from the list')
        if not (ROOT / 'CITATION.cff').is_file():
            raise ValueError('Missing software citation metadata')
        print(json.dumps({'status': 'DOCUMENTATION_CHECKED_NOT_LEAN_CHECKED',
                          'documents': len(DOCS), 'relative_links': links,
                          'proof_modules': modules, 'theorem_route': route,
                          'selected_reports': len(expected), 'checkpoint': checkpoint}))
        return 0
    except (OSError, ValueError, KeyError, IndexError) as exc:
        print(json.dumps({'status': 'DOCUMENTATION_CHECK_FAILED', 'error': str(exc)}))
        return 1


if __name__ == '__main__':
    raise SystemExit(main())
