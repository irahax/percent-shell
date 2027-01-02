#!/usr/bin/env python3
"""Vendor the original RyoStore standalone-bar packages without rewriting them."""
from __future__ import annotations
import hashlib
import json
import shutil
import subprocess
import sys
from pathlib import Path

UPSTREAM_COMMIT = 'a422d7cd630705451f51762745e1fccdef5cd8e5'
PACKAGES = ["arcane","chroma","dynamic-island","end-4-pc","eridu","glasspane","gokko","hakuspace","ii-p3drovfx","imi","internet-angel","iris","karuma","lumania","minflair","nomarchy","orbit","oxta","python","qsbar","ricelin","sparkfrost","sukunabikona","tansu","valentines","waage"]

def run(*args: str) -> str:
    return subprocess.check_output(args, text=True).strip()

def main() -> int:
    if len(sys.argv) != 2:
        raise SystemExit('usage: vendor-ryostore-bars.py PATH_TO_RYOSTORE_CHECKOUT')
    upstream = Path(sys.argv[1]).resolve()
    repo_root = Path(__file__).resolve().parents[1]
    actual_commit = run('git', '-C', str(upstream), 'rev-parse', 'HEAD')
    if actual_commit != UPSTREAM_COMMIT:
        raise SystemExit(f'Unexpected RyoStore revision: {actual_commit}')
    registry_path = upstream / 'subshells' / 'registry.json'
    registry = json.loads(registry_path.read_text(encoding='utf-8'))
    entries = {item['id']: item for item in registry.get('subshells', [])}
    missing = [name for name in PACKAGES if name not in entries]
    if missing:
        raise SystemExit('Missing registry entries: ' + ', '.join(missing))
    target_root = repo_root / 'vendor' / 'ryostore'
    target_root.mkdir(parents=True, exist_ok=True)
    copied = []
    for package_id in PACKAGES:
        item = entries[package_id]
        if not item.get('metadata', {}).get('standaloneBar', False):
            raise SystemExit(f'{package_id} is not marked standaloneBar in the pinned registry')
        source_dir = upstream / 'subshells' / package_id
        manifest_path = source_dir / 'manifest.json'
        manifest = json.loads(manifest_path.read_text(encoding='utf-8'))
        for entry in manifest.get('files', []):
            source_file = source_dir / entry['source']
            if not source_file.is_file():
                raise SystemExit(f'Missing source file: {source_file}')
            payload = source_file.read_bytes()
            if len(payload) != entry['size']:
                raise SystemExit(f'Size mismatch: {source_file}')
            digest = hashlib.sha256(payload).hexdigest()
            if digest != entry['sha256']:
                raise SystemExit(f'SHA-256 mismatch: {source_file}')
        destination = target_root / 'subshells' / package_id
        if destination.exists():
            shutil.rmtree(destination)
        shutil.copytree(source_dir, destination, symlinks=True)
        copied.append({
            'id': package_id,
            'name': item.get('name', package_id),
            'author': item.get('author', 'Unknown'),
            'license': item.get('license', 'See package LICENSE'),
            'version': item.get('version', 'unknown'),
            'source': f'https://github.com/Ryoku-dev/ryostore/tree/{UPSTREAM_COMMIT}/subshells/{package_id}',
        })
    filtered_registry = {
        key: value for key, value in registry.items() if key != 'subshells'
    }
    filtered_registry['subshells'] = [entries[name] for name in PACKAGES]
    (target_root / 'registry.json').write_text(
        json.dumps(filtered_registry, ensure_ascii=False, indent=2) + '\n', encoding='utf-8'
    )
    for source_name, target_name in [('LICENSE', 'STORE-LICENSE'), ('README.md', 'STORE-README.md')]:
        source_file = upstream / source_name
        if source_file.is_file():
            shutil.copy2(source_file, target_root / target_name)
    lines = [
        '# Vendored standalone bar packages',
        '',
        'The package directories below are copied verbatim from the upstream RyoStore repository.',
        'The importer does not rewrite QML, assets, manifests, IDs, or package metadata.',
        'PercentShell display labels are mapped separately by its own UI catalogue.',
        '',
        f'- Upstream: https://github.com/Ryoku-dev/ryostore',
        f'- Pinned commit: `{UPSTREAM_COMMIT}`',
        '- Source branch at import: `unstable-dev`',
        '',
        'Each package retains its original `LICENSE`, `NOTICE`, `PROVENANCE.txt`, `README.md`,',
        'manifest, QML, data, assets, tests, and screenshots as provided by the source repository.',
        'Check the individual package folder before redistributing or modifying its contents.',
        '',
        '## Packages',
        '',
    ]
    for item in copied:
        lines.append(f"- `{item['id']}` — {item['name']} {item['version']} — {item['license']} — {item['author']}")
        lines.append(f"  - {item['source']}")
    (target_root / 'UPSTREAM.md').write_text('\n'.join(lines) + '\n', encoding='utf-8')
    print(f'Vendored and checksum-verified {len(copied)} standalone bar packages.')
    print(f'Location: {target_root.relative_to(repo_root)}')
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
