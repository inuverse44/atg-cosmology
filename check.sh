set -euo pipefail
lake build
lake env lean Audit.lean | tee .lake/audit.txt
python3 - <<'PY'
import re
from pathlib import Path
report = Path('.lake/audit.txt').read_text()
for name in ['pell_step', 'conjugate_error', 'recorded_entry', 'forget_record',
             'outer_minor', 'rounded_minor', 'retained_cost', 'two_sheets',
             'trace_multiple', 'trace_gap', 'trace_split',
             'quadratic_pair', 'congruence_norm', 'place_balance',
             'shared_read_bijective', 'check_unique', 'sweep_unique',
             'copy_bound', 'copy_liminf', 'mix_scale', 'mix_vanish', 'minor_dvd', 'minor_abs',
             'score_mul', 'score_pow', 'score_sum_bound',
             'rank_mono_make', 'diag_cut_rank', 'cw_cut_rank',
             'make_refl', 'make_trans', 'no_split_match',
             'match_diagonal', 'wire_le_triangle', 'unit_triangle',
             'parity_identity', 'edge_scale', 'triangle_scale', 'cost_scale', 'remaining', 'cost_efolds']:
    if f"'AtgCosmology.{name}' does not depend on any axioms" in report:
        continue
    match = re.search(r"'AtgCosmology\." + name + r"' depends on axioms:\s*\[([^\]]*)\]", report)
    if not match or set(map(str.strip, match[1].split(','))) - {'propext','Classical.choice','Quot.sound'}:
        raise SystemExit(f'Check axioms for {name}')
PY
