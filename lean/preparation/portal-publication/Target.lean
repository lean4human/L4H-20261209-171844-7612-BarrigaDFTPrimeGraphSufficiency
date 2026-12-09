import Mathlib

open scoped Matrix.Norms.L2Operator

noncomputable def barrigaEdgeCount {n : ℕ} (G : SimpleGraph (Fin n)) : ℕ := by
  classical
  exact G.edgeFinset.card

noncomputable def barrigaFourierEntry {n : ℕ} (j k : Fin n) : ℂ :=
  Complex.exp (-(2 : ℂ) * (Real.pi : ℂ) * Complex.I *
    (j.val : ℂ) * (k.val : ℂ) / (n : ℂ)) / (Real.sqrt (n : ℝ) : ℂ)

/-- The interaction length is absorbed into the real coupling matrix. -/
noncomputable def barrigaCouplingEvolution {n : ℕ} (C : Matrix (Fin n) (Fin n) ℝ) :
    Matrix (Fin n) (Fin n) ℂ :=
  NormedSpace.exp (Matrix.of fun j k => -Complex.I * (C j k : ℂ))

def barrigaRealizesDFT {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∃ (C : Matrix (Fin n) (Fin n) ℝ)
    (outOrder inOrder : Equiv.Perm (Fin n)) (outPhase inPhase : Fin n → ℂ),
    (∀ j k, C j k = C k j) ∧
    (∀ j k, j ≠ k → (C j k ≠ 0 ↔ G.Adj j k)) ∧
    (∀ j, ‖outPhase j‖ = 1) ∧
    (∀ k, ‖inPhase k‖ = 1) ∧
    (∀ j k, outPhase j * barrigaCouplingEvolution C (outOrder j) (inOrder k) *
      inPhase k = barrigaFourierEntry j k)

/-- Barriga et al., arXiv:2609.05644v1, §III.D, first conjecture, equation (40). -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)), n.Prime → G.Connected →
    Nat.choose (n - 1) 2 ≤ barrigaEdgeCount G →
    barrigaEdgeCount G ≤ Nat.choose n 2 →
    barrigaRealizesDFT G
