#!/usr/bin/env python3
"""Check private-dependency credential presence without reading or printing its value."""
import json
import os
from pathlib import Path

out = Path('ci-diagnostics/access')
out.mkdir(parents=True, exist_ok=True)
present = bool(os.environ.get('PATH1_READ_TOKEN', '').strip())
report = {
    'status': 'PRIVATE_DEPENDENCY_CREDENTIAL_PRESENT_NOT_YET_TESTED' if present else 'PRIVATE_DEPENDENCY_ACCESS_BLOCKED',
    'path1_commit': '38522f90a0b2c1115db61d56809e2e57ec133aeb',
    'required_secret': 'PATH1_READ_TOKEN',
    'credential_value_logged': False,
    'lean_checked': False,
    'lean_compilation_started': False,
    'm1_complete': False,
    'whole_execution_cost_certificate': False
}
(out / 'RESULT.json').write_text(json.dumps(report, indent=2) + '\n')
if not present:
    print('::error::PRIVATE_DEPENDENCY_ACCESS_BLOCKED: add PATH1_READ_TOKEN with read-only Contents access to ATL-LEAN. Do not paste the token in chat or code.')
    raise SystemExit(2)
print(report['status'])
