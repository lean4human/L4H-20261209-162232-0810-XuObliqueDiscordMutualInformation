import Mathlib

open Matrix
open scoped BigOperators CStarAlgebra Classical ComplexOrder Kronecker Matrix MatrixOrder

/-- Positive semidefinite complex matrices of trace one. -/
def XuObliqueDiscord.DensityState (ι : Type*) [Fintype ι] [DecidableEq ι] :=
  {ρ : CStarMatrix ι ι ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

/-- Trace out the left subsystem. -/
noncomputable def XuObliqueDiscord.partialTraceLeft {A B : Type*} [Fintype A]
    (ρ : Matrix (A × B) (A × B) ℂ) : Matrix B B ℂ :=
  fun b d => ∑ a, ρ (a, b) (a, d)

/-- Trace out the right subsystem. -/
noncomputable def XuObliqueDiscord.partialTraceRight {A B : Type*} [Fintype B]
    (ρ : Matrix (A × B) (A × B) ℂ) : Matrix A A ℂ :=
  fun a c => ∑ b, ρ (a, b) (c, b)

/-- Von Neumann entropy in nats. -/
noncomputable def XuObliqueDiscord.entropy {ι : Type*} [Fintype ι] [DecidableEq ι]
    (ρ : CStarMatrix ι ι ℂ) : ℝ :=
  -(Matrix.trace (ρ * CFC.log ρ)).re

noncomputable def XuObliqueDiscord.mutualInformation {A B : Type*}
    [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
    (ρ : CStarMatrix (A × B) (A × B) ℂ) : ℝ :=
  XuObliqueDiscord.entropy (CStarMatrix.ofMatrix (XuObliqueDiscord.partialTraceRight ρ)) +
    XuObliqueDiscord.entropy (CStarMatrix.ofMatrix (XuObliqueDiscord.partialTraceLeft ρ)) -
    XuObliqueDiscord.entropy ρ

noncomputable def XuObliqueDiscord.kraus {n : ℕ}
    (v w : Module.Basis (Fin n) ℂ (Fin n → ℂ)) (i : Fin n) :
    Matrix (Fin n) (Fin n) ℂ :=
  Matrix.vecMulVec (v i) (star (w i))

noncomputable def XuObliqueDiscord.rawOperation {nA nB : ℕ}
    (v w : Module.Basis (Fin nA) ℂ (Fin nA → ℂ))
    (ρ : Matrix (Fin nA × Fin nB) (Fin nA × Fin nB) ℂ) :
    Matrix (Fin nA × Fin nB) (Fin nA × Fin nB) ℂ :=
  ∑ i, (XuObliqueDiscord.kraus v w i ⊗ₖ (1 : Matrix (Fin nB) (Fin nB) ℂ)) * ρ *
    (XuObliqueDiscord.kraus v w i ⊗ₖ (1 : Matrix (Fin nB) (Fin nB) ℂ))ᴴ

/-- The trace over B of the sum of dual-vector sandwiches in Eq. (13). -/
noncomputable def XuObliqueDiscord.normalizer {nA nB : ℕ}
    (w : Module.Basis (Fin nA) ℂ (Fin nA → ℂ))
    (ρ : Matrix (Fin nA × Fin nB) (Fin nA × Fin nB) ℂ) : ℝ :=
  (XuObliqueDiscord.partialTraceRight (∑ i,
    (Matrix.replicateRow Unit (star (w i)) ⊗ₖ (1 : Matrix (Fin nB) (Fin nB) ℂ)) * ρ *
      (Matrix.replicateRow Unit (star (w i)) ⊗ₖ (1 : Matrix (Fin nB) (Fin nB) ℂ))ᴴ) () ()).re

/-- The matrix of the normalized local operation from Eq. (13). -/
noncomputable def XuObliqueDiscord.operation {nA nB : ℕ}
    (v w : Module.Basis (Fin nA) ℂ (Fin nA → ℂ))
    (ρ : Matrix (Fin nA × Fin nB) (Fin nA × Fin nB) ℂ) :
    CStarMatrix (Fin nA × Fin nB) (Fin nA × Fin nB) ℂ :=
  CStarMatrix.ofMatrix ((XuObliqueDiscord.normalizer w ρ)⁻¹ •
    XuObliqueDiscord.rawOperation v w ρ)

/-- Jianwei Xu, Oblique discord, arXiv:1506.00404v1, Conjecture (22). -/
def wishpool_target_prop : Prop :=
  ∀ nA nB : ℕ, ∀ v w : Module.Basis (Fin nA) ℂ (Fin nA → ℂ),
    (∀ i, star (v i) ⬝ᵥ v i = 1) →
    (∀ i j, star (v i) ⬝ᵥ w j = if i = j then 1 else 0) →
    ∀ ρ : XuObliqueDiscord.DensityState (Fin nA × Fin nB),
      let M := CStarMatrix.ofMatrix.symm ρ.1
      0 < XuObliqueDiscord.normalizer w M →
        XuObliqueDiscord.mutualInformation (XuObliqueDiscord.operation v w M) ≤
          XuObliqueDiscord.mutualInformation ρ.1
