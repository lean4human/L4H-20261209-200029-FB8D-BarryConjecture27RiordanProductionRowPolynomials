import Mathlib

open Finset Polynomial

/-- The finite Pascal matrix. -/
def Barry27.pascal (N : ℕ) : Matrix (Fin N) (Fin N) ℤ :=
  fun i j => i.val.choose j.val

/-- The off-diagonal entries in the first row of the source multiplier. -/
def Barry27.firstRowUpdate (N : ℕ) : Matrix (Fin N) (Fin N) ℤ :=
  fun i j => if i.val = 0 ∧ j.val ≠ 0 then 1 else 0

/-- Barry's tilde-Sigma. -/
def Barry27.firstRowOnes (N : ℕ) : Matrix (Fin N) (Fin N) ℤ :=
  1 + Barry27.firstRowUpdate N

/-- The principal block of the Pascal-times-tilde-Sigma product. -/
def Barry27.sourceBlock (N : ℕ) : Matrix (Fin N) (Fin N) ℤ :=
  Barry27.pascal N * Barry27.firstRowOnes N

/-- The polynomial encoding a row by column index. -/
noncomputable def Barry27.rowPolynomial {N : ℕ} (row : Fin N → ℤ) : Polynomial ℤ :=
  ∑ k, row k • X ^ k.val

/-- Production entry, obtained from row i+1 of the collected inverse rows. -/
noncomputable def Barry27.production (i k : ℕ) : ℤ :=
  if h : k < i + 2 then (Barry27.sourceBlock (i + 2))⁻¹ 0 ⟨k, h⟩ else 0

/-- The generated array, starting from the unit row and multiplying on the right. -/
noncomputable def Barry27.generatedRow : ℕ → ℕ → ℤ
  | 0, k => if k = 0 then 1 else 0
  | n + 1, k => ∑ i ∈ range (n + 1), Barry27.generatedRow n i * Barry27.production i k

/-- The polynomial of row n in the generated array. -/
noncomputable def Barry27.rowSum (n : ℕ) : Polynomial ℤ :=
  Barry27.rowPolynomial (fun k : Fin (n + 1) => Barry27.generatedRow n k.val)

/-- Barry, Conjecture 27, arXiv:2108.13537v1, p. 22. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    Barry27.rowSum n = 1 + (1 - X) * ∑ i ∈ range n, ∏ j ∈ range i, (1 - X + C (j : ℤ))
