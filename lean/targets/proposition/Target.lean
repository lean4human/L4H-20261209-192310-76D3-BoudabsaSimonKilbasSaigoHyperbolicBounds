import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

/-- The coefficient of degree n in the Kilbas–Saigo series. -/
noncomputable def BoudabsaSimon.ksCoeff (α m l : ℝ) (n : ℕ) : ℝ :=
  ∏ k ∈ Finset.range n,
    Real.Gamma (1 + α * (k * m + l)) / Real.Gamma (1 + α * (k * m + l + 1))

/-- The Kilbas–Saigo function on the real axis. -/
noncomputable def BoudabsaSimon.kilbasSaigo (α m l z : ℝ) : ℝ :=
  ∑' n : ℕ, BoudabsaSimon.ksCoeff α m l n * z ^ n

/-- Boudabsa–Simon, arXiv:2012.05666v1, Conjecture 4.5. -/
def wishpool_target_prop : Prop :=
  ∀ α m l x : ℝ, 0 < α → α ≤ 1 → 0 < m → m - 1 / α < l → 0 ≤ x →
    1 / (1 + Real.Gamma (1 + α * (l - m)) / Real.Gamma (1 + α * (l - m + 1)) * x) ≤
      BoudabsaSimon.kilbasSaigo α m l (-x) ∧
    BoudabsaSimon.kilbasSaigo α m l (-x) ≤
      1 / (1 + Real.Gamma (1 + α * l) / Real.Gamma (1 + α * (1 + l)) * x)
