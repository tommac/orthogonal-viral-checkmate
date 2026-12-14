import OrthogonalCheckmate

/-!
  Run `lake env lean AxiomAudit.lean`.
  Every theorem must report `does not depend on any axioms` or only standard core axioms.
-/

open OrthogonalCheckmate

#print axioms b2m_loss_induces_dual_resistance
#print axioms cd155_uncoating_persists_under_b2m_loss
#print axioms single_receptor_bistable_escape_flux
#print axioms single_receptor_escape_diverges
#print axioms total_flux_cancels_mutation
#print axioms orthogonal_checkmate_lyapunov_contraction
#print axioms geometric_lyapunov_bound
#print axioms minimax_orthogonal_allocation_optimal
#print axioms single_virus_boundaries_strictly_suboptimal
#print axioms witness_msscrc_checkmate
#print axioms witness_pdac_checkmate
#print axioms witness_gbm_checkmate
