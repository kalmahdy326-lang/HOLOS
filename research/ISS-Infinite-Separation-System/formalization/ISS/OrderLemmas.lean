 /-
  UNCOMPILED DRAFT. NOT VERIFIED. NO PASS LOG ENTRY.
  Lean version: 4.36.0 (pinned; not yet tested).
  Mathlib revision: fc4f59e577feb1a4956671bc04ac18aaaf8cd842 (pinned; not yet tested).
  Source: Manuscript v1.2, Section 1 (Lemmas 1.1, 1.2, partial).
  Deferred: |ab| = |a||b| and the triangle inequality, not needed below.
-/
import ISS.Basic

namespace ISS
variable {R : Type*} [ISSRing R]
local notation "ε" => (ISSRing.eps : R)

theorem eps_pos : (0 : R) < ε := ISSRing.A1_pos

theorem zero_lt_one_iss : (0 : R) < 1 := lt_trans ISSRing.A1_pos ISSRing.A1_lt_one

theorem add_le_add_right_iss {a b : R} (c : R) (h : a ≤ b) : a + c ≤ b + c :=
  ISSRing.add_le_add_right' a b c h

theorem sub_nonneg_iss {a b : R} : 0 ≤ b - a ↔ a ≤ b := by
  constructor
  · intro h
    have := add_le_add_right_iss a h
    simpa using this
  · intro h
    have := add_le_add_right_iss (-a) h
    simpa [sub_eq_add_neg] using this

theorem sub_pos_iss {a b : R} : 0 < b - a ↔ a < b := by
  constructor
  · intro h
    refine lt_of_le_of_ne (sub_nonneg_iss.mp h.le) ?_
    intro hab
    rw [hab, sub_self] at h
    exact lt_irrefl _ h
  · intro h
    refine lt_of_le_of_ne (sub_nonneg_iss.mpr h.le) ?_
    intro h0
    have hb : a = b := by
      have := congrArg (· + a) h0
      simpa using this
    exact h.ne hb

theorem nonpos_of_neg_nonneg {a : R} (h : 0 ≤ -a) : a ≤ 0 := by
  have := add_le_add_right_iss a h
  simpa using this

/-- Lemma 1.1 (weak multiplication monotonicity). -/
theorem mul_le_mul_right_iss {a b c : R} (h : a ≤ b) (hc : 0 ≤ c) : a * c ≤ b * c := by
  have h2 : 0 ≤ (b - a) * c := ISSRing.A3 _ _ (sub_nonneg_iss.mpr h) hc
  have e : (b - a) * c = b * c - a * c := by ring
  rw [e] at h2
  exact sub_nonneg_iss.mp h2

theorem mul_le_mul_left_iss {a b c : R} (h : a ≤ b) (hc : 0 ≤ c) : c * a ≤ c * b := by
  rw [mul_comm c a, mul_comm c b]
  exact mul_le_mul_right_iss h hc

/-- External natural multiples. -/
theorem nsmul_le_nsmul_iss {x y : R} (h : x ≤ y) (n : ℕ) : n • x ≤ n • y := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [succ_nsmul, succ_nsmul]
    calc k • x + x ≤ k • y + x := add_le_add_right_iss x ih
      _ ≤ k • y + y := by
        have := add_le_add_right_iss (k • y) h
        rw [add_comm (k • y) x, add_comm (k • y) y] at *
        exact this

theorem nsmul_mul_iss (n : ℕ) (a b : R) : (n • a) * b = n • (a * b) := by
  rw [nsmul_eq_mul, nsmul_eq_mul, mul_assoc]

/-- Powers of nonnegative elements. -/
theorem pow_nonneg_iss {a : R} (ha : 0 ≤ a) (m : ℕ) : 0 ≤ a ^ m := by
  induction m with
  | zero => rw [pow_zero]; exact zero_lt_one_iss.le
  | succ k ih => rw [pow_succ]; exact ISSRing.A3 _ _ ih ha

theorem pow_le_pow_iss {a b : R} (ha : 0 ≤ a) (hab : a ≤ b) (m : ℕ) : a ^ m ≤ b ^ m := by
  induction m with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, pow_succ]
    calc a ^ k * a ≤ b ^ k * a := mul_le_mul_right_iss ih ha
      _ ≤ b ^ k * b := mul_le_mul_left_iss hab (pow_nonneg_iss (ha.trans hab) k)

/-- Absolute value, defined by hand to avoid Mathlib class dependencies. -/
def iabs (x : R) : R := if 0 ≤ x then x else -x

theorem iabs_nonneg (x : R) : 0 ≤ iabs x := by
  unfold iabs
  split_ifs with h
  · exact h
  · have hx : x ≤ 0 := (not_le.mp h).le
    have := add_le_add_right_iss (-x) hx
    simpa using this

theorem iabs_eq_or_neg (x : R) : iabs x = x ∨ iabs x = -x := by
  unfold iabs
  split_ifs <;> simp

end ISS
