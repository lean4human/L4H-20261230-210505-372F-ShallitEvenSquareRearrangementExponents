import Mathlib
import Target

theorem Shallit.sq_mod_nine (t : ℕ) :
    t ^ 2 % 9 = 0 ∨ t ^ 2 % 9 = 1 ∨ t ^ 2 % 9 = 4 ∨ t ^ 2 % 9 = 7 := by
  have h : t % 9 < 9 := Nat.mod_lt t (by norm_num)
  rw [Nat.pow_mod]
  interval_cases t % 9 <;> simp

theorem Shallit.two_pow_odd_mod_nine (k : ℕ) :
    2 ^ (2 * k + 1) % 9 = 2 ∨ 2 ^ (2 * k + 1) % 9 = 8 ∨ 2 ^ (2 * k + 1) % 9 = 5 := by
  induction k with
  | zero => left; norm_num
  | succ k ih =>
    have e : 2 ^ (2 * (k + 1) + 1) = 4 * 2 ^ (2 * k + 1) := by ring
    rw [e, Nat.mul_mod]
    rcases ih with h | h | h <;> rw [h] <;> simp

theorem Shallit.digit_sum_mod (a b : ℕ)
    (h : List.Perm (Nat.digits 10 a) (Nat.digits 10 b)) : a % 9 = b % 9 := by
  have ha := Nat.modEq_nine_digits_sum a
  have hb := Nat.modEq_nine_digits_sum b
  have hs : (Nat.digits 10 a).sum = (Nat.digits 10 b).sum := h.sum_eq
  rw [hs] at ha
  exact ha.trans hb.symm

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  obtain ⟨t, _, _, hperm⟩ := hn
  have hmod := Shallit.digit_sum_mod (2 ^ n) (t ^ 2) hperm
  rcases Nat.even_or_odd' n with ⟨k, hk | hk⟩
  · exact ⟨k, hk⟩
  · exfalso
    rw [hk] at hmod
    have h1 := Shallit.two_pow_odd_mod_nine k
    have h2 := Shallit.sq_mod_nine t
    omega
