import Mathlib

abbrev TierzModes (N : ℕ) := Matrix (Fin N) (Fin N) ℂ
abbrev TierzFock (N : ℕ) := ExteriorAlgebra ℂ (TierzModes N)

/-- The matrix of degree-one creators on the full fermionic Fock space. -/
noncomputable def tierzCreatorMatrix (N : ℕ) : Matrix (Fin N) (Fin N) (TierzFock N) :=
  fun i j => ExteriorAlgebra.ι ℂ (Matrix.single i j 1)

/-- The supercharge element of Eq. (1). -/
noncomputable def tierzSupercharge (p N : ℕ) : TierzFock N :=
  Matrix.trace (tierzCreatorMatrix N ^ p)

/-- The sector map of Eq. (4), viewed in the ambient exterior algebra.
The inclusion of the degree-(R + p) sector preserves the rank. -/
noncomputable def tierzSectorMap (p N R : ℕ) :
    ExteriorAlgebra.exteriorPower ℂ R (TierzModes N) →ₗ[ℂ] TierzFock N where
  toFun z := tierzSupercharge p N * (z : TierzFock N)
  map_add' a b := mul_add _ (a : TierzFock N) (b : TierzFock N)
  map_smul' c a := by
    change tierzSupercharge p N * (c • (a : TierzFock N)) =
      c • (tierzSupercharge p N * (a : TierzFock N))
    rw [mul_smul_comm]

/-- The polynomial of sector ranks from Eq. (62). -/
noncomputable def tierzRankPolynomial (p N : ℕ) : Polynomial ℤ :=
  (Finset.range (N ^ 2 + 1)).sum fun R =>
    Polynomial.monomial R
      (Module.finrank ℂ (LinearMap.range (tierzSectorMap p N R)) : ℤ)

/-- The BPS polynomial in the rank-polynomial form of Eq. (63). -/
noncomputable def tierzBPSPolynomial (p N : ℕ) : Polynomial ℤ :=
  (1 + Polynomial.X) ^ (N ^ 2) - (1 + Polynomial.X ^ p) * tierzRankPolynomial p N

/-- Tierz's Conjecture 1, Eq. (58). -/
def wishpool_target_prop : Prop :=
  ∀ (p N : ℕ), Odd p → 5 ≤ p → p ≤ 2 * N - 1 →
    ((1 + Polynomial.X : Polynomial ℤ) ^ N) ∣ tierzBPSPolynomial p N
