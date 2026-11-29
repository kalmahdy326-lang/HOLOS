 /-
  UNCOMPILED DRAFT. NOT VERIFIED. NO PASS LOG ENTRY.
  Lean version: 4.36.0 (pinned; not yet tested).
  Mathlib revision: fc4f59e577feb1a4956671bc04ac18aaaf8cd842 (pinned; not yet tested).
  Source: Manuscript v1.2, Theorems 2.1, 2.4, 3.4; Corollaries 2.2, 2.3.
-/
import ISS.OrderLemmas

namespace ISS
variable {R : Type*} [ISSRing R]
local notation "ε" => (ISSRing.eps : R)

def IsInfinitesimal (x : R) : Prop := ∀ n : ℕ, 0 < n → n • iabs x < 1

/-- Theorem 3.4: ε² = 0. -/
theorem eps_mul_eps : ε * ε = 0 := by
  have hpos : (0 : R) < ε := eps_pos
  have h0 : 0 ≤ ε * ε := ISSRing.A3 _ _ hpos.le hpos.le
  have hle : ε ≤ ε → ε * ε ≤ ε := fun _ => by
    have := mul_le_mul_right_iss (ISSRing.A1_lt_one : ε < 1).le hpos.le
    simpa using this
  by_contra hne
  have hlt : 0 < ε * ε := lt_of_le_of_ne h0 (Ne.symm hne)
  have hge : ε ≤ ε * ε := ISSRing.A2 _ hlt
  have heq : ε * ε = ε := le_antisymm (hle le_rfl) hge
  have h2 : (2 : ℕ) • ε < 1 := ISSRing.A4 2 (by norm_num)
  have h3 : 0 < 1 - (2 : ℕ) • ε := sub_pos_iss.mpr h2
  have h4 : 0 ≤ ε * (1 - (2 : ℕ) • ε) := ISSRing.A3 _ _ hpos.le h3.le
  have h5 : ε * (1 - (2 : ℕ) • ε) = -ε := by
    rw [nsmul_eq_mul]; push_cast
    calc ε * (1 - 2 * ε) = ε - 2 * (ε * ε) := by ring
      _ = ε - 2 * ε := by rw [heq]
      _ = -ε := by ring
  rw [h5] at h4
  exact absurd (lt_of_lt_of_le hpos (nonpos_of_neg_nonneg h4)) (lt_irrefl _)

/-- Theorem 2.1, direction I ⊆ Ann(ε). -/
theorem mul_eps_eq_zero_of_infinitesimal {x : R} (hx : IsInfinitesimal x) : x * ε = 0 := by
  have hpos : (0 : R) < ε := eps_pos
  have key : iabs x * ε = 0 := by
    by_contra hne
    have h0 : 0 ≤ iabs x * ε := ISSRing.A3 _ _ (iabs_nonneg x) hpos.le
    have hlt : 0 < iabs x * ε := lt_of_le_of_ne h0 (Ne.symm hne)
    have hge : ε ≤ iabs x * ε := ISSRing.A2 _ hlt
    have h2a : (2 : ℕ) • iabs x < 1 := hx 2 (by norm_num)
    have h6 : ((2 : ℕ) • iabs x) * ε ≤ 1 * ε := mul_le_mul_right_iss h2a.le hpos.le
    have h7 : (2 : ℕ) • ε ≤ (2 : ℕ) • (iabs x * ε) := nsmul_le_nsmul_iss hge 2
    rw [← nsmul_mul_iss] at h7
    have h8 : (2 : ℕ) • ε ≤ ε := by
      calc (2 : ℕ) • ε ≤ ((2 : ℕ) • iabs x) * ε := h7
        _ ≤ 1 * ε := h6
        _ = ε := one_mul _
    rw [two_nsmul] at h8
    have h9 : 0 ≤ ε - (ε + ε) := sub_nonneg_iss.mpr h8
    have e : ε - (ε + ε) = -ε := by ring
    rw [e] at h9
    exact absurd (lt_of_lt_of_le hpos (nonpos_of_neg_nonneg h9)) (lt_irrefl _)
  rcases iabs_eq_or_neg x with h | h
  · rw [h] at key; exact key
  · rw [h, neg_mul, neg_eq_zero] at key; exact key

/-- Theorem 2.1, direction Ann(ε) ⊆ I. -/
theorem infinitesimal_of_mul_eps_eq_zero {x : R} (hx : x * ε = 0) : IsInfinitesimal x := by
  have hpos : (0 : R) < ε := eps_pos
  have ha : iabs x * ε = 0 := by
    rcases iabs_eq_or_neg x with h | h
    · rw [h]; exact hx
    · rw [h, neg_mul, hx, neg_zero]
  intro n hn
  by_contra hnot
  have h1 : 1 ≤ n • iabs x := not_lt.mp hnot
  have h2 : 1 * ε ≤ (n • iabs x) * ε := mul_le_mul_right_iss h1 hpos.le
  rw [nsmul_mul_iss, ha, smul_zero, one_mul] at h2
  exact absurd hpos (not_lt.mpr h2)

/-- Theorem 2.1: I = Ann(ε). -/
theorem infinitesimal_iff_mul_eps_eq_zero (x : R) : IsInfinitesimal x ↔ x * ε = 0 :=
  ⟨mul_eps_eq_zero_of_infinitesimal, infinitesimal_of_mul_eps_eq_zero⟩

/-- Corollary 2.2: I as an ambient ideal. -/
def infIdeal : Ideal R where
  carrier := {x | x * ε = 0}
  add_mem' := by
    intro a b ha hb
    simp only [Set.mem_setOf_eq] at *
    rw [add_mul, ha, hb, add_zero]
  zero_mem' := by simp
  smul_mem' := by
    intro c x hx
    simp only [Set.mem_setOf_eq, smul_eq_mul] at *
    rw [mul_assoc, hx, mul_zero]

theorem mem_infIdeal_iff {x : R} : x ∈ (infIdeal : Ideal R) ↔ IsInfinitesimal x :=
  (infinitesimal_iff_mul_eps_eq_zero x).symm

/-- Corollary 2.3: convexity. -/
theorem infIdeal_convex {a b c : R} (ha : a ∈ (infIdeal : Ideal R))
    (hc : c ∈ (infIdeal : Ideal R)) (hab : a ≤ b) (hbc : b ≤ c) :
    b ∈ (infIdeal : Ideal R) := by
  have hpos : (0 : R) < ε := eps_pos
  have hca : c - a ∈ (infIdeal : Ideal R) := Ideal.sub_mem _ hc ha
  have h1 : 0 ≤ b - a := sub_nonneg_iss.mpr hab
  have h2 : b - a ≤ c - a := by
    have := add_le_add_right_iss (-a) hbc
    simpa [sub_eq_add_neg] using this
  have h3 : (b - a) * ε ≤ (c - a) * ε := mul_le_mul_right_iss h2 hpos.le
  have h4 : 0 ≤ (b - a) * ε := ISSRing.A3 _ _ h1 hpos.le
  have h5 : (c - a) * ε = 0 := hca
  rw [h5] at h3
  have h6 : (b - a) * ε = 0 := le_antisymm h3 h4
  have h7 : b - a ∈ (infIdeal : Ideal R) := h6
  have := Ideal.add_mem _ h7 ha
  simpa using this

/-- Theorem 2.4, radical part: x^m ∈ I with m ≥ 1 implies x ∈ I. -/
theorem infIdeal_radical {x : R} {m : ℕ} (hm : 0 < m)
    (h : x ^ m ∈ (infIdeal : Ideal R)) : x ∈ (infIdeal : Ideal R) := by
  have hpos : (0 : R) < ε := eps_pos
  have hxm : x ^ m * ε = 0 := h
  have ha0 : 0 ≤ iabs x := iabs_nonneg x
  have ham : (iabs x) ^ m * ε = 0 := by
    rcases iabs_eq_or_neg x with hh | hh
    · rw [hh]; exact hxm
    · rw [hh, neg_pow]
      rcases neg_one_pow_eq_or R m with h1 | h1
      · rw [h1, one_mul]; exact hxm
      · rw [h1, neg_one_mul, neg_mul, hxm, neg_zero]
  have key : iabs x * ε = 0 := by
    by_contra hne
    have hlt : 0 < iabs x * ε :=
      lt_of_le_of_ne (ISSRing.A3 _ _ ha0 hpos.le) (Ne.symm hne)
    have hge : ε ≤ iabs x * ε := ISSRing.A2 _ hlt
    have chain : ∀ k : ℕ, 1 ≤ k → ε ≤ iabs x ^ k * ε := by
      intro k hk
      induction k, hk using Nat.le_induction with
      | base => simpa using hge
      | succ k hk ih =>
        have h' := mul_le_mul_left_iss ih ha0
        calc ε ≤ iabs x * ε := hge
          _ ≤ iabs x * (iabs x ^ k * ε) := h'
          _ = iabs x ^ (k + 1) * ε := by ring
    have h'' := chain m hm
    rw [ham] at h''
    exact absurd hpos (not_lt.mpr h'')
  show x * ε = 0
  rcases iabs_eq_or_neg x with hh | hh
  · rw [hh] at key; exact key
  · rw [hh, neg_mul, neg_eq_zero] at key; exact key

end ISS
