import Target
import Erdos18.MainTheorem

theorem factorial_lower_three (n : ℕ) (hn : 7 ≤ n) : 3 ^ n ≤ n.factorial := by
  induction n, hn using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    rw [pow_succ', Nat.factorial_succ]
    exact Nat.mul_le_mul (by omega) ih

theorem loglog_factorial (n : ℕ) (hn : 7 ≤ n) :
    Real.log (n : ℝ) ≤ Real.log (Real.log (n.factorial : ℝ)) := by
  have h3 : Real.exp 1 ≤ 3 := by linarith [Real.exp_one_lt_d9]
  have hn' : 0 < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
  apply Real.log_le_log hn'
  apply Real.le_log_iff_exp_le (by positivity) |>.mpr
  calc
    Real.exp (n : ℝ) = Real.exp 1 ^ n := by rw [← Real.exp_nat_mul, mul_one]
    _ ≤ (3 : ℝ) ^ n := pow_le_pow_left₀ (Real.exp_pos _).le h3 _
    _ ≤ (n.factorial : ℝ) := by exact_mod_cast factorial_lower_three n hn

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨C, hC⟩ := Erdos18.erdos18_alpha5
  refine ⟨6, by norm_num, ?_⟩
  intro N
  obtain ⟨k, hk⟩ := exists_nat_gt (Real.exp (max C 0))
  let n := max 7 (max k (N+1))
  have hn : 7 ≤ n := le_max_left _ _
  have hkn : k ≤ n := (le_max_left _ _).trans (le_max_right _ _)
  have hN : N < n := (Nat.lt_succ_self N).trans_le
    ((le_max_right _ _).trans (le_max_right _ _))
  have hn' : 0 < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
  have hlog : max C 0 < Real.log (n : ℝ) :=
    (Real.lt_log_iff_exp_lt hn').mpr (hk.trans_le (Nat.cast_le.mpr hkn))
  have h0 : 0 ≤ max C 0 := le_max_right _ _
  have hl := h0.trans_lt hlog
  have hp : 0 < (Real.log (n : ℝ)) ^ 5 := by positivity
  have hc : erdos18Covers n.factorial ⌊max C 0 * (Real.log (n : ℝ)) ^ 5⌋₊ := by
    intro t ht hlt
    obtain ⟨D, hD, hsum, hcard⟩ := hC n (by omega) t ht hlt.le
    refine ⟨D, ?_, Nat.le_floor (hcard.trans ?_), hsum⟩
    · intro d hd
      exact Nat.mem_divisors.mpr ⟨(hD d hd).1, (Nat.factorial_pos n).ne'⟩
    · exact mul_le_mul_of_nonneg_right (le_max_left C 0) hp.le
  refine ⟨n.factorial, hN.trans_le (Nat.self_le_factorial n),
    ⟨Nat.factorial_pos _, _, hc⟩, ?_⟩
  have hu : erdos18H n.factorial ≤ ⌊max C 0 * (Real.log (n : ℝ)) ^ 5⌋₊ :=
    Nat.sInf_le hc
  calc
    (erdos18H n.factorial : ℝ) ≤ max C 0 * Real.log (n : ℝ) ^ 5 :=
      (Nat.cast_le.mpr hu).trans (Nat.floor_le (mul_nonneg h0 hp.le))
    _ < Real.log (n : ℝ) * Real.log (n : ℝ) ^ 5 := mul_lt_mul_of_pos_right hlog hp
    _ = Real.log (n : ℝ) ^ (6 : ℕ) := by ring
    _ ≤ Real.log (Real.log (n.factorial : ℝ)) ^ (6 : ℕ) :=
      pow_le_pow_left₀ hl.le (loglog_factorial n hn) _
    _ = Real.log (Real.log (n.factorial : ℝ)) ^ (6 : ℝ) := by norm_cast
