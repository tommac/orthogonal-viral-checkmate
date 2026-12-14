# Orthogonal Viral-Immune Checkmate: Structural B2M–FcRn and CD155–TIGIT Bistability Across Cold Solid Tumors

**Tom Maciejewski** · Preprint, 2026 · [Read the paper (PDF)](paper.pdf) · [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25180083.svg)](https://doi.org/10.5281/zenodo.25180083)

## Abstract

Immunologically cold solid malignancies—including liver-metastatic microsatellite-stable colorectal carcinoma (MSS-CRC), KRAS-mutant pancreatic ductal adenocarcinoma (PDAC), and malignant glioblastoma (GBM)—exhibit frequent primary and acquired resistance to T-cell checkpoint blockade and single-agent oncolytic virotherapy. Here we identify an atomic-level cross-resistance coupling between adaptive immune escape and enteroviral uncoating that creates an exploitable evolutionary trap. Heavy-atom coordinate analysis of the human Neonatal Fc Receptor (FcRn) bound to an Enterovirus B capsid (RCSB PDB 6ILM) shows that beta-2-microglobulin (B2M) forms a 58-pair ($\le 4.0$ \AA{}; 51-pair at $\le 3.8$ \AA{}), 21-hydrogen-bond scaffold bracing the FCGRT heavy chain as it exerts mechanical strain (Asn149–VP1 Ser92 at $2.39$ \AA{} and Asp145–VP1 Gln99 at $2.87$ \AA{}) adjacent to the VP1 sphingosine pocket factor ($2.36$ \AA{} at Asn194). Thus, somatic B2M loss—erasing surface MHC Class I to evade CD8+ T cells—simultaneously collapses FcRn-mediated enteroviral uncoating. However, MHC-I loss exposes B2M-null subclones to Natural Killer (NK) “missing-self” lysis, selecting for compensatory CD155 (PVR) overexpression to engage inhibitory TIGIT. Because monomeric CD155 Domain D1 triggers capsid uncoating independently of B2M (PDB 3J8F; Ser87–VP1 Lys297 at $2.81$ \AA{}, Glu71–VP3 Lys62 at $3.23$ \AA{}), pairing FcRn- and CD155-tropic viruses with PD-1/TIGIT blockade traps tumors across both escape poles. Three theorems, machine-checked in Lean 4.35.0, establish single-receptor escape bounds, mutation-invariant Lyapunov contraction, and minimax carrier allocation across MSS-CRC, PDAC, and GBM.

## What was done

- Direct Model-1 heavy-atom coordinate proof on RCSB PDB 6ILM and 3J8F (`anc/pdb_interface_coords_22.json`, `anc/verify_and_plot_checkmate.py`) quantifying the 58-pair (<= 4.0 A; 51-pair at <= 3.8 A), 21-hydrogen-bond B2M-FCGRT scaffold underlying FcRn pocket-factor ejection versus monomeric, B2M-independent CD155 canyon compression.
- Bistable clonal escape and mutation-invariant Lyapunov checkmate proofs (Theorems 1-2): proves single-agent FcRn-restricted virotherapy plus MHC-I-restricted CD8+ stimulation deterministically enriches B2M-null subclones when CD155-TIGIT suppresses NK lysis below r_2, while orthogonal FcRn + CD155 co-delivery plus PD-1/TIGIT blockade cancels somatic mutation flux +-mu x_1 identically in L = x_1 + x_2.
- Closed-form minimax optimal carrier budget allocation (Theorem 3) across pan-cancer receptor priors—MSS-CRC (f_p* approx 0.40-0.45), KRAS-mutant PDAC (f_p* approx 0.50-0.52), and malignant GBM (f_p* approx 0.80-0.82)—verified with step-refined continuous-time ODE trajectories.
- Zero-dependency Lean 4.35.0 formalization (`anc/lean/`, package `OrthogonalCheckmate`, 12 theorems, core `Init` only, zero `sorry`, zero custom axioms) with recorded `#print axioms` audit (`AxiomAudit-output.txt`).

## Contents

| File | What it is |
|---|---|
| [`paper.pdf`](paper.pdf) | The paper (9 pages) |
| [`paper.tex`](paper.tex) | Its LaTeX source |
| [`figures/`](figures/) | Vector PDF figures included by `paper.tex` (`fig1_structural_bistability.pdf`, `fig2_pancancer_checkmate.pdf`). |
| [`anc/lean/`](anc/lean/) | Zero-dependency Lean 4.35.0 formalization (`OrthogonalCheckmate`, 12 theorems) and `#print axioms` audit (`AxiomAudit.lean`, `AxiomAudit-output.txt`). |
| [`anc/verify_and_plot_checkmate.py`](anc/verify_and_plot_checkmate.py) | Standalone Python 3 verifier (standard library only; ~1 second) recomputing all 6ILM and 3J8F heavy-atom interface counts from `anc/pdb_interface_coords_22.json`, pan-cancer ODE trajectories with step-refinement checks, `anc/certificate_checkmate.json`, and vector PDF figures. |
| [`anc/verification-output.txt`](anc/verification-output.txt) | What the scripts printed when this version was built |

## Checking the computations

```bash
python3 anc/verify_and_plot_checkmate.py
```

## Citing this paper

```bibtex
@misc{maciejewski2026checkmate,
  author = {Maciejewski, Tom},
  title  = {Orthogonal {Viral-Immune} {Checkmate}: {Structural} {B2M}–FcRn and {CD155}–TIGIT {Bistability} {Across} {Cold} {Solid} {Tumors}},
  year   = {2026},
  note   = {Preprint},
  doi    = {10.5281/zenodo.25180083},
}
```

## Status

This is a preprint and has not been peer reviewed. If you find an error, please open an issue.

## License

The paper is licensed under [CC BY 4.0](LICENSE). The code in `anc/` and `figures/` is under the [MIT License](LICENSE-CODE).
