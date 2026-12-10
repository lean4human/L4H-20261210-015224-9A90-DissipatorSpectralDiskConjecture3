import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Analysis.Complex.Basic

open Complex Matrix
open scoped BigOperators

noncomputable def DissipatorSpectralDiskTarget.dissipator {N : ℕ}
    (L ρ : Matrix (Fin N) (Fin N) ℂ) : Matrix (Fin N) (Fin N) ℂ :=
  L * ρ * Lᴴ - (1 / 2 : ℂ) • (Lᴴ * L * ρ + ρ * (Lᴴ * L))

noncomputable def DissipatorSpectralDiskTarget.generator {N m : ℕ}
    (γ : Fin m → ℝ) (L : Fin m → Matrix (Fin N) (Fin N) ℂ)
    (ρ : Matrix (Fin N) (Fin N) ℂ) : Matrix (Fin N) (Fin N) ℂ :=
  ∑ k, (γ k : ℂ) • DissipatorSpectralDiskTarget.dissipator (L k) ρ

noncomputable def DissipatorSpectralDiskTarget.scale {N m : ℕ}
    (γ : Fin m → ℝ) (L : Fin m → Matrix (Fin N) (Fin N) ℂ) : ℝ :=
  sSup {r : ℝ | ∃ ψ : Fin N → ℂ,
    (∑ i, ‖ψ i‖ ^ 2) = 1 ∧
      r = ‖star ψ ⬝ᵥ
        (DissipatorSpectralDiskTarget.generator γ L (vecMulVec ψ (star ψ)) *ᵥ ψ)‖}

def wishpool_target_prop : Prop :=
  ∀ (N m : ℕ) (γ : Fin m → ℝ) (L : Fin m → Matrix (Fin N) (Fin N) ℂ),
    (∀ k, 0 ≤ γ k) → (∀ k, (L k).trace = 0) →
    0 < DissipatorSpectralDiskTarget.scale γ L →
    ∀ (lam : ℂ) (X : Matrix (Fin N) (Fin N) ℂ),
      X ≠ 0 → DissipatorSpectralDiskTarget.generator γ L X = lam • X →
        ‖1 + lam / (DissipatorSpectralDiskTarget.scale γ L : ℂ)‖ ≤ 1
