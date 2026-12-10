import Mathlib

open _root_.Matrix
open scoped BigOperators ComplexOrder CStarAlgebra

noncomputable def guoJinLOCCMarginal {n d : ℕ} (ψ : ((Fin n → Fin d) → ℂ)) (i : Fin n) : CStarMatrix (Fin d) (Fin d) ℂ :=
  CStarMatrix.ofMatrix fun a b => ∑ x : Fin n → Fin d, if x i = a then ψ x * star (ψ (Function.update x i b)) else 0

noncomputable def guoJinLOCCMaxMarginalEntropy {n d : ℕ} (ψ : ((Fin n → Fin d) → ℂ)) : ℝ :=
  ⨆ i : Fin n, -(Matrix.trace (guoJinLOCCMarginal ψ i * CFC.log (guoJinLOCCMarginal ψ i))).re / Real.log 2

noncomputable def guoJinLOCCApplyLocal {n d : ℕ} (K : Matrix (Fin d) (Fin d) ℂ) (i : Fin n) (ψ : ((Fin n → Fin d) → ℂ)) : ((Fin n → Fin d) → ℂ) :=
  fun x => ∑ a, K (x i) a * ψ (Function.update x i a)

def wishpool_target_prop : Prop :=
  ∀ (n d m : ℕ) (ψ : ((Fin n → Fin d) → ℂ)) (i : Fin n) (K : Fin m → Matrix (Fin d) (Fin d) ℂ),
    (∑ x, Complex.normSq (ψ x)) = 1 → ∑ r, (K r)ᴴ * K r = 1 →
      (∑ r, if (∑ x, Complex.normSq (guoJinLOCCApplyLocal (K r) i ψ x)) = 0 then 0 else
        (∑ x, Complex.normSq (guoJinLOCCApplyLocal (K r) i ψ x)) *
          guoJinLOCCMaxMarginalEntropy (((Real.sqrt ((∑ x, Complex.normSq (guoJinLOCCApplyLocal (K r) i ψ x))))⁻¹ : ℂ) • guoJinLOCCApplyLocal (K r) i ψ))
        ≤ guoJinLOCCMaxMarginalEntropy ψ
