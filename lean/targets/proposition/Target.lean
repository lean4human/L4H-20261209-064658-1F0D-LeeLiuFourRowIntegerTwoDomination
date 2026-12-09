import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Combinatorics.SimpleGraph.Prod

open SimpleGraph
open scoped BigOperators

/-- The four-row grid is the Cartesian product of the two path graphs. -/
abbrev LeeLiuFourRow.grid (n : ℕ) : SimpleGraph (Fin 4 × Fin n) :=
  pathGraph 4 □ pathGraph n

/-- The open neighbourhood of a vertex of the four-row grid. -/
def LeeLiuFourRow.neighbors (n : ℕ) (v : Fin 4 × Fin n) : Finset (Fin 4 × Fin n) :=
  (LeeLiuFourRow.grid n).neighborFinset v

/-- Values lie in `{0, 1, 2}` and every closed neighbourhood has weight at least two. -/
def LeeLiuFourRow.IsTwoDominating (n : ℕ) (f : Fin 4 × Fin n → ℕ) : Prop :=
  (∀ v, f v ≤ 2) ∧ ∀ v, 2 ≤ f v + ∑ u ∈ LeeLiuFourRow.neighbors n v, f u

/-- The minimum total weight of an integer `{2}`-dominating function. -/
noncomputable def LeeLiuFourRow.gamma2 (n : ℕ) : ℕ :=
  sInf {w | ∃ f, LeeLiuFourRow.IsTwoDominating n f ∧ ∑ v, f v = w}

/-- Jia-Ying Lee and Chia-An Liu, arXiv:2502.00134v1, Conjecture 3.7. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 49 ≤ n → LeeLiuFourRow.gamma2 n = 2 * n - (n - 9) / 10
