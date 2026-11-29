 /-
  UNCOMPILED DRAFT. NOT VERIFIED. NO PASS LOG ENTRY.
  Lean version: 4.36.0 (pinned; not yet tested).
  Mathlib revision: fc4f59e577feb1a4956671bc04ac18aaaf8cd842 (pinned; not yet tested).
  Source: ISS Master Manuscript v1.2, Section 0 (frozen definitions).
  A3 gives only 0 ≤ x*y. No strict positivity of products is assumed.
-/
import Mathlib

namespace ISS

/-- Commutative ring, total order, translation-invariant, with ε satisfying A1–A4.
    `n • ε` is the external n-fold sum. -/
class ISSRing (R : Type*) extends CommRing R, LinearOrder R where
  add_le_add_right' : ∀ a b c : R, a ≤ b → a + c ≤ b + c
  eps : R
  A1_pos : 0 < eps
  A1_lt_one : eps < 1
  A2 : ∀ x : R, 0 < x → eps ≤ x
  A3 : ∀ x y : R, 0 ≤ x → 0 ≤ y → 0 ≤ x * y
  A4 : ∀ n : ℕ, 0 < n → n • eps < 1

end ISS
