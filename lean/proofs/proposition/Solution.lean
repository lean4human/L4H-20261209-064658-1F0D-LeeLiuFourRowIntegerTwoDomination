-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22

import Target
import D5.S3.Combinatorics.Graph.Domination.LeeLiuFourRowIntegerDomination

open D5.S3.Combinatorics.Graph.Domination.LeeLiuThreeRowIntegerDomination

private theorem neighbors_match (n : ℕ) (v : Fin 4 × Fin n) :
    LeeLiuFourRow.neighbors n v = (grid 4 n).neighborFinset v := by
  ext u
  simp only [LeeLiuFourRow.neighbors, SimpleGraph.mem_neighborFinset]

private theorem domination_matches (n : ℕ) (f : Fin 4 × Fin n → ℕ) :
    LeeLiuFourRow.IsTwoDominating n f ↔ IsTwoDominating 4 n f := by
  unfold LeeLiuFourRow.IsTwoDominating IsTwoDominating
  simp only [neighbors_match]

private theorem minimum_matches (n : ℕ) : LeeLiuFourRow.gamma2 n = gamma2 4 n := by
  unfold LeeLiuFourRow.gamma2 gamma2
  simp only [domination_matches]

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  exact (minimum_matches n).trans
    (D5.S3.Combinatorics.Graph.Domination.LeeLiuFourRowIntegerDomination.result n hn)
