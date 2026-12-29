import Mathlib

def finiteT0QuasiMetric (X : Type) (d : X → X → ℝ) : Prop :=
  (∀ x y, 0 ≤ d x y) ∧ (∀ x, d x x = 0) ∧
  (∀ x y z, d x z ≤ d x y + d y z) ∧
  (∀ x y, d x y = 0 → d y x = 0 → x = y)

def wishpool_target_prop : Prop :=
  ∀ (X : Type) [Fintype X] [Nonempty X] (d : X → X → ℝ),
    finiteT0QuasiMetric X d → (∀ x y, d x y = d y x) →
    ∀ x, (∑ y : X, (d x y - d y x)) = 0
