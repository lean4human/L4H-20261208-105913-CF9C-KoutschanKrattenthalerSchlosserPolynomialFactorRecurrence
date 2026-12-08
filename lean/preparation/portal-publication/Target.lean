import Mathlib.Algebra.Polynomial.FieldDivision
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

open scoped BigOperators
open Polynomial

/-- Equation (1.2) for the nonnegative lower indices used in (8.10). -/
noncomputable def KKS17.binom (a : Polynomial ℚ) (k : ℕ) : Polynomial ℚ :=
  C ((k.factorial : ℚ)⁻¹) * ∏ r ∈ Finset.range k, (a - C (r : ℚ))

/-- The determinant of the matrix D_n(x) from (8.10). -/
noncomputable def KKS17.determinant (n : ℕ) : Polynomial ℚ :=
  (Matrix.of fun i j : Fin n =>
    C ((4 : ℚ) ^ i.val) *
        binom (X + C (i.val : ℚ) + C (2 * (j.val : ℚ) + 3)) (2 * j.val + 3) +
      binom (X - C (i.val : ℚ) + C (2 * (j.val : ℚ) + 3)) (2 * j.val + 3)).det

/-- The full factor multiplying Pol_n(x) in Theorem 16. -/
noncomputable def KKS17.normalization (n : ℕ) : Polynomial ℚ :=
  C (2 * (6 : ℚ) ^ n.choose 2 *
      ∏ i ∈ Finset.range n, ((i.factorial : ℚ) / ((2 * i + 3).factorial : ℚ))) *
    (X + 2) * (X + 3) *
    (∏ i ∈ Finset.range n, ∏ r ∈ Finset.range (n - i),
      (X + C (3 * (i : ℚ) + 1 + (r : ℚ))))

/-- The polynomial quotient in (8.10), used only at positive sizes. -/
noncomputable def KKS17.pol (n : ℕ) : Polynomial ℚ :=
  determinant n / normalization n

/-- The left-hand side of the conjectured recurrence. -/
noncomputable def KKS17.recurrence (n : ℕ) : Polynomial ℚ :=
  let a : Polynomial ℚ := C (n : ℚ)
  3 * pol (n + 3) -
    2 * (18 * a^2 + 9 * a * X + 72 * a - 3 * X^2 - 3 * X + 49) * pol (n + 2) +
    (135 * a^4 + 108 * a^3 * X + 810 * a^3 - 54 * a^2 * X^2 + 108 * a^2 * X +
      1395 * a^2 - 52 * a * X^3 - 510 * a * X^2 - 1100 * a * X + 120 * a -
      9 * X^4 - 152 * X^3 - 855 * X^2 - 1780 * X - 1020) * pol (n + 1) -
    6 * (a + 1) * (a - X - 2) * (a + X + 2) * (3 * a + X + 3) *
      (3 * a + X + 5) * (3 * a + X + 7) * pol n

/-- Koutschan–Krattenthaler–Schlosser, arXiv:2401.08481v1, Conjecture 17. -/
def wishpool_target_prop : Prop :=
  KKS17.pol 1 = 1 ∧
  KKS17.pol 2 = C (1 / 3 : ℚ) * (3 * X^2 + 31 * X + 60) ∧
  KKS17.pol 3 = C (1 / 9 : ℚ) * (9 * X^4 + 234 * X^3 + 2061 * X^2 + 6956 * X + 7680) ∧
  ∀ n : ℕ, 1 ≤ n → KKS17.recurrence n = 0
