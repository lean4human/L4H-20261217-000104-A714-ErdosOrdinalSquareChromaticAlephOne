import Mathlib

universe u

open Cardinal Ordinal
open scoped Cardinal Ordinal

def wishpool_target_prop : Prop :=
  let α : Ordinal.{u} := (ω_ 2) * (ω_ 2)
  ∃ G : SimpleGraph α.ToType,
    G.chromaticCardinal = ℵ_ 1 ∧
      ∀ X : Set α.ToType, typeLT X < α →
        (G.induce X).chromaticCardinal ≤ ℵ₀
