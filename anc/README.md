# Ancillary Verification Artifacts (`22-orthogonal-viral-checkmate`)

## Contents

1. `verify_and_plot_checkmate.py`: Deterministic standard-library Python 3 verifier and vector PDF figure generator.
   - Verifies heavy-atom Euclidean distances from RCSB PDB Model 1 coordinates (`6ILM` Echovirus 6 + human FcRn/B2M + Sphingosine `SPH 301`; `3J8F` Poliovirus Type 1 + human CD155 Domain D1).
   - Integrates the pan-cancer two-compartment multi-clonal ODEs across liver-metastatic MSS-CRC, KRAS-mutant PDAC, and malignant GBM (`certificate_checkmate.json`).
   - Regenerates `../draft/figures/fig1_structural_bistability.pdf` and `../draft/figures/fig2_pancancer_checkmate.pdf`.
2. `lean/` (`OrthogonalCheckmate`): Zero-dependency Lean 4.35.0 (`Init` only) formalization of Theorems 1, 2, and 3 (`b2m_loss_induces_dual_resistance`, `cd155_uncoating_persists_under_b2m_loss`, `single_receptor_bistable_escape_flux`, `single_receptor_escape_diverges`, `total_flux_cancels_mutation`, `orthogonal_checkmate_lyapunov_contraction`, `geometric_lyapunov_bound`, `minimax_orthogonal_allocation_optimal`, `single_virus_boundaries_strictly_suboptimal`, and three pan-cancer witnesses).

## Reproduction

```bash
python3 anc/verify_and_plot_checkmate.py
cd anc/lean && lake build && lake env lean AxiomAudit.lean
```
