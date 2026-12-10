-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S1.Recurrence.Algebraic.BarryConjecture27

open D5.S1.Recurrence.Algebraic

theorem wishpool_solution : wishpool_target_prop := by
  intro n
  have production_eq (i k : ℕ) :
      Barry27.production i k = BarryConjecture27.production i k := by
    rfl
  have generatedRow_eq (r k : ℕ) :
      Barry27.generatedRow r k = BarryConjecture27.generatedRow r k := by
    induction r generalizing k with
    | zero => simp only [Barry27.generatedRow, BarryConjecture27.generatedRow]
    | succ r ih =>
        simp only [Nat.succ_eq_add_one, Barry27.generatedRow,
          BarryConjecture27.generatedRow, ih, production_eq]
  simpa only [Barry27.rowSum, BarryConjecture27.rowSum, Barry27.rowPolynomial,
    BarryConjecture27.rowPolynomial, generatedRow_eq] using BarryConjecture27.conjecture27 n
