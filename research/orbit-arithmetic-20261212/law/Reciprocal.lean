import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
Uniform bound for reciprocal sums on any positive set on which each
iterate of the shortcut is injective. This includes every finite portion
of a nonrepeating path. A rational moment (26/15)^k handles the count
without importing an asymptotic probability estimate.
-/
namespace Peak
open Finset

def T (x : ℕ) : ℕ := if x % 2 = 0 then x / 2 else (3*x+1)/2

def grade : ℕ → ℕ → ℕ
  | 0, _ => 0
  | n+1, x => x % 2 + grade n (T x)

theorem T_pos {x : ℕ} (hx : 0 < x) : 0 < T x := by
  unfold T
  split <;> omega

theorem iterate_pos {x : ℕ} (hx : 0 < x) (n : ℕ) : 0 < T^[n] x := by
  induction n with
  | zero => exact hx
  | succ n ih => rw [Function.iterate_succ_apply']; exact T_pos ih

theorem T_linear (a b : ℕ) : T (2*a+b) = 3^(b%2)*a + T b := by
  unfold T
  rw [Nat.mul_add_mod]
  rcases Nat.mod_two_eq_zero_or_one b with h | h <;> rw [h] <;> norm_num <;> omega

private theorem split_sum (f : ℕ → ℝ) (n : ℕ) :
    ∑ i ∈ range (n*2), f i = ∑ i ∈ range n, (f (2*i) + f (2*i+1)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.succ_mul, sum_range_succ, sum_range_succ, ih, sum_range_succ]
    rw [Nat.mul_comm n 2]
    ring

private theorem grade_twice (n a b i : ℕ) :
    grade (n+1) (a*(2*i)+b) =
      b%2 + grade n ((3^(b%2)*a)*i + T b) := by
  rw [show a*(2*i) = 2*(a*i) by ring, grade, Nat.mul_add_mod, T_linear, mul_assoc]

/-- Exact weighted count on every odd progression, with arbitrary offset. -/
theorem grade_sum (q : ℝ) (n a b : ℕ) (ha : a%2 = 1) :
    ∑ i ∈ range (2^n), q ^ grade n (a*i+b) = (1+q)^n := by
  induction n generalizing a b with
  | zero => simp [grade]
  | succ n ih =>
    rw [pow_succ, split_sum]
    simp only [show ∀ i, a*(2*i+1)+b = a*(2*i)+(a+b) from fun i => by ring,
      grade_twice, pow_add, sum_add_distrib, ← mul_sum]
    have ho : ∀ c : ℕ, (3^(c%2)*a)%2 = 1 := by
      intro c
      rcases Nat.mod_two_eq_zero_or_one c with e | e <;>
        rw [e, Nat.mul_mod, ha] <;> norm_num
    rw [ih _ _ (ho b), ih _ _ (ho (a+b)), pow_succ, Nat.add_mod a b 2, ha]
    rcases Nat.mod_two_eq_zero_or_one b with e | e <;> rw [e] <;> norm_num <;> ring

theorem interval_sum (q : ℝ) (n : ℕ) :
    ∑ x ∈ Ico (2^n) (2^(n+1)), q ^ grade n x = (1+q)^n := by
  rw [sum_Ico_eq_sum_range, show (2:ℕ)^(n+1)-2^n = 2^n by rw [pow_succ]; omega]
  simpa only [one_mul, Nat.add_comm (2^n)] using grade_sum q n 1 (2^n) rfl

/-- Real bound on an arbitrary positive lift of the first n parities. -/
theorem iterate_bound (n x : ℕ) :
    (T^[n] x : ℝ) ≤ 3 ^ grade n x * ((x:ℝ)/2^n + 1) := by
  induction n generalizing x with
  | zero => simp [grade]
  | succ n ih =>
    rw [Function.iterate_succ_apply, grade, pow_add]
    apply (ih (T x)).trans
    rw [mul_comm ((3:ℝ) ^ (x % 2)), mul_assoc]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    rcases Nat.mod_two_eq_zero_or_one x with e | e
    · have ht : 2*(T x:ℝ) = x := by
        exact_mod_cast (show 2*T x = x by unfold T; rw [ite_eq_left e]; omega)
      rw [e, pow_zero, one_mul, pow_succ]
      have : (T x:ℝ)/2^n = x/(2^n*2 : ℝ) := by
        field_simp
        linarith
      rw [this]
    · have ht : 2*(T x:ℝ) = 3*x + 1 := by
        exact_mod_cast (show 2*T x = 3*x+1 by unfold T; rw [ite_eq_right (by omega)]; omega)
      rw [e, pow_one, pow_succ]
      have hlo : (1:ℝ) ≤ 2^n := one_le_pow₀ (by norm_num)
      field_simp
      linarith

theorem moment_bound {n x : ℕ} (hx : x < 2^(n+1)) :
    (T^[n] x : ℝ) ≤ (2*(26/15:ℝ)^grade n x)^2 := by
  have hx' : (x:ℝ) < 2^n * 2 := by exact_mod_cast (by rwa [← Nat.pow_succ])
  have h : (x:ℝ) / 2^n < 2 := (div_lt_iff₀ (by positivity)).mpr (by linarith)
  apply (iterate_bound n x).trans
  rw [mul_pow, pow_right_comm]
  calc
    _ ≤ (3:ℝ) ^ grade n x * 4 := by gcongr; linarith
    _ ≤ _ := by
      rw [mul_comm _ (4:ℝ)]
      norm_num
      gcongr
      norm_num

/-- The exact reciprocal bound on a dyadic interval under n-step injectivity. -/
theorem shell (n : ℕ) (S : Finset ℕ) (hs : S ⊆ Ico (2^n) (2^(n+1)))
    (hinj : Set.InjOn (T^[n]) ↑S) :
    ∑ x ∈ S, (1:ℝ)/x ≤ (49/50:ℝ)^n + 2 * (41/42:ℝ)^n := by
  let Y := (7/5:ℝ)^n
  have hy : 0 < Y := by unfold Y; positivity
  let A : ℕ → Prop := fun x => (T^[n] x : ℝ) ≤ Y^2
  let instA : DecidablePred A := fun x => inferInstanceAs (Decidable ((T^[n] x : ℝ) ≤ Y^2))
  have hlo : ((S.filter A).card:ℝ) ≤ Y^2 := by
    have hin : Set.MapsTo (T^[n]) ↑(S.filter A) ↑(Ioc 0 ⌊Y^2⌋₊) := by
      intro x hx
      obtain ⟨hxS,hA⟩ := mem_filter.mp hx
      have xpos : 0 < x := lt_of_lt_of_le (by positivity) (mem_Ico.mp (hs hxS)).1
      exact mem_Ioc.mpr ⟨iterate_pos xpos n, Nat.le_floor hA⟩
    have hc := card_le_card_of_injOn _ hin
      (hinj.mono (show ↑(S.filter A) ⊆ (↑S:Set ℕ) from fun _ h => (mem_filter.mp h).1))
    rw [Nat.card_Ioc, Nat.sub_zero] at hc
    exact (Nat.cast_le.mpr hc).trans (Nat.floor_le (by positivity))
  let B := S.filter (fun x => ¬A x)
  have hhi : (B.card:ℝ) * Y ≤ 2 * (1+(26/15:ℝ))^n := by
    calc
      _ ≤ ∑ x ∈ B, 2 * (26/15:ℝ)^grade n x := by
        rw [← nsmul_eq_mul]
        apply card_nsmul_le_sum
        intro x hx
        obtain ⟨hxS,hn⟩ := mem_filter.mp hx
        have ht := moment_bound (mem_Ico.mp (hs hxS)).2
        have hsq := (lt_of_not_ge hn).trans_le ht
        nlinarith [show 0 < (26/15:ℝ)^grade n x by positivity]
      _ ≤ ∑ x ∈ Ico (2^n) (2^(n+1)), 2 * (26/15:ℝ)^grade n x := by
        apply sum_le_sum_of_subset_of_nonneg
        · exact fun _ h => hs (mem_filter.mp h).1
        · intros; positivity
      _ = _ := by rw [← mul_sum, interval_sum]
  have hc : (S.card:ℝ) ≤ Y^2 + 2*(1+(26/15:ℝ))^n / Y := by
    rw [← card_filter_add_card_filter_not (s := S) A, Nat.cast_add]
    exact add_le_add hlo ((le_div_iff₀ hy).mpr hhi)
  calc
    _ ≤ (S.card:ℝ) * (1/(2:ℝ)^n) := by
      rw [← nsmul_eq_mul]
      apply sum_le_card_nsmul
      intro x hx
      apply one_div_le_one_div_of_le (by positivity)
      exact_mod_cast (mem_Ico.mp (hs hx)).1
    _ ≤ (Y^2 + 2*(1+(26/15:ℝ))^n / Y) * (1/2^n) := by
      exact mul_le_mul_of_nonneg_right hc (by positivity)
    _ = _ := by
      unfold Y
      rw [add_mul, pow_right_comm, show (49/50:ℝ)=(7/5:ℝ)^2/2 by norm_num,
        show (41/42:ℝ)=(1+26/15)/(7/5)/2 by norm_num]
      simp only [div_pow]
      ring

private theorem partial_bound (n : ℕ) (S : Finset ℕ) (hp : ∀ x ∈ S, 0 < x)
    (hinj : ∀ t, Set.InjOn (T^[t]) ↑S) :
    ∑ x ∈ S with x < 2^n, (1:ℝ)/x ≤
      ∑ i ∈ range n, ((49/50:ℝ)^i + 2 * (41/42:ℝ)^i) := by
  induction n with
  | zero =>
    have hEmpty : S.filter (fun x => x < 2^0) = ∅ := by
      apply eq_empty_of_forall_notMem
      intro x hx
      obtain ⟨h,h'⟩ := mem_filter.mp hx
      have := hp x h
      omega
    rw [hEmpty, range_zero, sum_empty, sum_empty]
  | succ n ih =>
    rw [sum_range_succ, ← sum_filter_add_sum_filter_not _
      (fun x : ℕ => x < 2^n) (fun x : ℕ => (1:ℝ)/x)]
    have hlow : (S.filter (fun x => x < 2^(n+1))).filter
        (fun x => x < 2^n) = S.filter (fun x => x < 2^n) := by
      ext x
      simp only [mem_filter, pow_succ]
      exact ⟨fun h => ⟨h.1.1,h.2⟩, fun h => ⟨⟨h.1, by omega⟩,h.2⟩⟩
    rw [hlow]
    apply add_le_add ih
    apply shell
    · intro x hx
      obtain ⟨h,h'⟩ := mem_filter.mp hx
      exact mem_Ico.mpr ⟨le_of_not_gt h', (mem_filter.mp h).2⟩
    · apply (hinj n).mono
      intro x hx
      exact (mem_filter.mp (mem_filter.mp hx).1).1

theorem reciprocal (S : Finset ℕ) (hp : ∀ x ∈ S, 0 < x)
    (hinj : ∀ t, Set.InjOn (T^[t]) ↑S) :
    ∑ x ∈ S, (1:ℝ)/x ≤ 134 := by
  let n := S.sup id
  have hS : S.filter (fun x => x < 2^n) = S := by
    apply filter_true_of_mem
    intro x hx
    exact lt_of_le_of_lt (show x ≤ n from le_sup (f := id) hx) Nat.lt_two_pow_self
  have ht := partial_bound n S hp hinj
  rw [hS, sum_add_distrib, ← mul_sum] at ht
  apply ht.trans
  have hl := geom_sum_mul (49/50:ℝ) n
  have hr := geom_sum_mul (41/42:ℝ) n
  linarith [show 0 ≤ (49/50:ℝ)^n by positivity, show 0 ≤ (41/42:ℝ)^n by positivity]

theorem path_reciprocal {x : ℕ} (hp : 0 < x)
    (hinj : Function.Injective (fun i : ℕ => T^[i] x)) (n : ℕ) :
    ∑ i ∈ range n, (1:ℝ)/(T^[i] x : ℝ) ≤ 134 := by
  let f := fun i : ℕ => T^[i] x
  have hh : Set.InjOn f ↑(range n) := hinj.injOn
  rw [← sum_image (f := fun v : ℕ => (1:ℝ)/v) hh]
  apply reciprocal
  · intro y hy
    obtain ⟨i, _, rfl⟩ := mem_image.mp hy
    exact iterate_pos hp i
  · intro t y hy z hz h
    obtain ⟨i, _, rfl⟩ := mem_image.mp hy
    obtain ⟨j, _, rfl⟩ := mem_image.mp hz
    change T^[t] (T^[i] x) = T^[t] (T^[j] x) at h
    rw [← Function.iterate_add_apply, ← Function.iterate_add_apply] at h
    rw [Nat.add_left_cancel (hinj h)]

#print axioms grade_sum
#print axioms shell
#print axioms reciprocal
#print axioms path_reciprocal
end Peak
