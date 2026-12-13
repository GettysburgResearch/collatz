import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Max

/-!
The threshold 3/5. All times here are ordinary shortcut steps.
A ladder edge ends at a new weak nonnegative low *after* the
source date. The proof uses neither a cycle bound nor an external
computational verification range.
-/
namespace ThreeFifths

def T (x : ℕ) := if x % 2 = 0 then x / 2 else (3*x+1) / 2

def check (x : ℕ) : ℕ → Bool
  | 0 => x == 1
  | n+1 => if x = 1 then true else check (T x) n

def small : ℕ → Bool
  | 0 => true
  | n+1 => check (n+1) 150 && small n

set_option maxRecDepth 8000 in
set_option maxHeartbeats 8000000 in
theorem checked : small 319 = true := by decide +kernel

def Hits (x : ℕ) := ∃ n : ℕ, T^[n] x = 1

theorem from_check (n x : ℕ) (h : check x n = true) : Hits x := by
  induction n generalizing x with
  | zero =>
    simp [check] at h
    exact ⟨0,h⟩
  | succ n ih =>
    by_cases h1 : x = 1
    · exact ⟨0,h1⟩
    simp only [check, ite_eq_right h1] at h
    obtain ⟨k,hk⟩ := ih (T x) h
    exact ⟨k+1, by rw [Function.iterate_succ_apply]; exact hk⟩

theorem from_small (n x : ℕ) (h : small n = true) (hx : 0 < x) (hb : x ≤ n) : Hits x := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [small, Bool.and_eq_true] at h
    by_cases h1 : x = n+1
    · rw [h1]; exact from_check _ _ h.1
    exact ih h.2 (by omega)

theorem shift_bad {x : ℕ} (hb : ¬ Hits x) (n : ℕ) : ¬ Hits (T^[n] x) := by
  rintro ⟨k,hk⟩
  exact hb ⟨k+n, by rw [Function.iterate_add_apply]; exact hk⟩

theorem pos {x : ℕ} (hx : 0 < x) (n : ℕ) : 0 < T^[n] x := by
  induction n with
  | zero => exact hx
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    have step : ∀ y, 0 < y → 0 < T y := by
      intro y hy; unfold T; split <;> omega
    exact step _ ih

def High (x : ℕ) := ∀ n : ℕ, 320 ≤ T^[n] x

theorem high_iff {x : ℕ} (hx : 0 < x) : High x ↔ ¬ Hits x := by
  constructor
  · rintro h ⟨n, hn⟩
    have := h n
    omega
  · intro h n
    by_contra hn
    exact shift_bad h n (from_small _ _ checked (pos hx n) (by omega))

def Q (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => Q x n + (T^[n] x) % 2

def S (x n : ℕ) : ℤ := 5 * (Q x n : ℤ) - 3 * n

@[simp] theorem S_zero (x : ℕ) : S x 0 = 0 := by simp [S,Q]

theorem S_step (x n : ℕ) :
    S x (n+1) = S x n + (if (T^[n] x)%2 = 0 then -3 else 2) := by
  unfold S
  rw [Q]
  split <;> omega

theorem S_add (x n k : ℕ) : S x (n+k) = S x n + S (T^[n] x) k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [← Nat.add_assoc,S_step,ih,S_step (T^[n] x),add_assoc]
    rw [Nat.add_comm n k, Function.iterate_add_apply]

def Root (x : ℕ) := High x ∧ ∀ n, 0 ≤ S x n

def Word (x n : ℕ) :=
  0 < n ∧ 0 ≤ S x n ∧ ∀ i, 0 < i → i < n → S x n < S x i

theorem of_root {x n : ℕ} (hh : High x) (hw : Word x n)
    (he : Root (T^[n] x)) : Root x := by
  refine ⟨hh,fun i => ?_⟩
  by_cases hi : i < n
  · by_cases hz : i = 0
    · simp [hz]
    exact le_trans hw.2.1 (hw.2.2 i (by omega) hi).le
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le (by omega : n ≤ i)
  rw [S_add]
  exact add_nonneg hw.2.1 (he.2 k)

theorem later {x m n : ℕ} (hw : Word x n) (hm : 0 < m) (hlt : m < n) :
    ¬ Root (T^[m] x) := by
  intro he
  have h := hw.2.2 m hm hlt
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hlt.le
  rw [hk,S_add] at h
  have := he.2 k
  omega

theorem unique_successor {x m n : ℕ} (hm : Word x m) (hn : Word x n)
    (he : Root (T^[m] x)) (hf : Root (T^[n] x)) : m = n := by
  rcases lt_trichotomy m n with h|h|h
  · exact (later hn hm.1 h he).elim
  · exact h
  · exact (later hm hn.1 h hf).elim


theorem local_bound (x : ℕ) (h : 320 ≤ x) :
    (T x)^5 * (32^5 * 3^3) ≤ x^5 * 31^5 * 3^(5*(x%2)) := by
  by_cases he : x%2 = 0
  · have ht : 2*T x ≤ x := by unfold T; split <;> omega
    have h5 := Nat.pow_le_pow_left ht 5
    rw [mul_pow] at h5
    rw [he]
    norm_num
    linarith only [h5, Nat.zero_le (x^5)]
  · have ht : 640*T x ≤ 961*x := by unfold T; split <;> omega
    have h5 := Nat.pow_le_pow_left ht 5
    rw [mul_pow,mul_pow] at h5
    rw [show x%2 = 1 by omega]
    norm_num
    linarith only [h5, Nat.zero_le (x^5)]

theorem bound {x n : ℕ} (hh : ∀ i, i < n → 320 ≤ T^[i] x) :
    (T^[n] x)^5 * (32^5)^n * 3^(3*n) ≤ x^5 * (31^5)^n * 3^(5*Q x n) := by
  induction n with
  | zero => simp [Q]
  | succ n ih =>
    have h := local_bound _ (hh n (Nat.lt_succ_self _))
    have g := Nat.mul_le_mul_right ((32^5)^n * 3^(3*n)) h
    have f := Nat.mul_le_mul_right (31^5 * 3^(5*((T^[n] x)%2))) (ih fun i hi => hh i (by omega))
    rw [Function.iterate_succ_apply',Q,Nat.mul_add 5,Nat.mul_succ 3,
      pow_succ (32^5),pow_succ (31^5),pow_add,pow_add]
    exact le_trans (by convert g using 1; ring) (by convert f using 1 <;> ring)

theorem small_score {x n : ℕ} (hh : ∀ i, i < n → 320 ≤ T^[i] x)
    {b : ℕ} (hs : S x n ≤ b) :
    (T^[n] x)^5 * (32^5)^n ≤ x^5 * (31^5)^n * 3^b := by
  have h := bound hh
  have hq : 5*Q x n ≤ b + 3*n := by unfold S at hs; omega
  have g := Nat.mul_le_mul_left (x^5 * (31^5)^n) (Nat.pow_le_pow_right (by decide : 0 < 3) hq)
  rw [pow_add,← mul_assoc] at g
  exact Nat.le_of_mul_le_mul_right (le_trans h g) (by positivity)

theorem short {x n : ℕ} (hh : ∀ i, i < n → 320 ≤ T^[i] x)
    (hs : S x n ≤ 2) (hy : 0 < T^[n] x) :
    n < 90*x^5 := by
  have h := small_score hh (b:=2) hs
  have gr : (n+1)*(31^5)^n ≤ (32^5)^n * 10 := by
    have bern : ∀ k : ℕ, (k+10)*(31^5)^k ≤ (32^5)^k * 10 := by
      intro k
      induction k with
      | zero => simp
      | succ k ih =>
        rw [pow_succ (31^5), pow_succ (32^5)]
        calc
          _ ≤ ((k+10)*(31^5)^k)*32^5 := by
            rw [← mul_assoc, mul_right_comm _ ((31^5)^k),mul_right_comm (k+10)]
            exact Nat.mul_le_mul_right _ (by omega)
          _ ≤ _ := by rw [mul_right_comm _ (32^5)]; exact Nat.mul_le_mul_right _ ih
    exact le_trans (Nat.mul_le_mul_right _ (by omega)) (bern n)
  have h1 := le_trans gr (Nat.mul_le_mul_right 10
    (le_trans (Nat.le_mul_of_pos_left _ (by positivity)) h))
  rw [Nat.mul_right_comm _ ((31^5)^n) (3^2),Nat.mul_right_comm _ ((31^5)^n) 10] at h1
  have h2 := Nat.le_of_mul_le_mul_right h1 (by positivity)
  omega


theorem shift_high {x : ℕ} (h : High x) (n : ℕ) : High (T^[n] x) := by
  intro k
  rw [← Function.iterate_add_apply]
  exact h _

theorem reaches_root {x : ℕ} (h : High x) : ∃ n, Root (T^[n] x) := by
  have h0 : 320 ≤ x := h 0
  let b := 90*x^5
  have hb : 0 < b := by unfold b; positivity
  have hz : 0 ∈ Finset.range b := Finset.mem_range.mpr hb
  obtain ⟨n,_,hn⟩ := Finset.exists_min_image (Finset.range b) (S x) ⟨0,hz⟩
  have low := hn 0 hz
  rw [S_zero] at low
  refine ⟨n,shift_high h n,fun k => ?_⟩
  by_contra hc
  have hs : S x (n+k) < S x n := by rw [S_add]; omega
  have he : n+k < b := short (fun i _ => h i) (by omega) (by have := h (n+k); omega)
  exact (not_lt.mpr (hn _ (Finset.mem_range.mpr he))) hs

theorem reaches_strictly_later_root {x : ℕ} (h : High x) :
    ∃ n, 0 < n ∧ Root (T^[n] x) := by
  obtain ⟨n,hn⟩ := reaches_root (shift_high h 1)
  rw [← Function.iterate_add_apply] at hn
  exact ⟨n+1,by omega,hn⟩

theorem successor {x : ℕ} (h : Root x) :
    ∃ n, Word x n ∧ Root (T^[n] x) := by
  classical
  have h0 : 320 ≤ x := h.1 0
  let b := 90*x^5
  have hb : 0 < b := by unfold b; positivity
  have hz : 0 ∈ Finset.range b := Finset.mem_range.mpr hb
  obtain ⟨r,_,hr⟩ := Finset.exists_min_image (Finset.range b) (fun i => S x (i+1)) ⟨0,hz⟩
  have low : S x (r+1) ≤ 2 := by
    have l : S x (r+1) ≤ S x (0+1) := hr 0 hz
    rw [S_step x 0, S_zero] at l
    split at l <;> omega
  have ge : ∀ i, 0 < i → S x (r+1) ≤ S x i := by
    rintro (_|i) hi
    · omega
    by_contra hg
    have he : i+1 < b := short (fun j _ => h.1 j) (by omega)
      (by have := h.1 (i+1); omega)
    exact hg (hr i (Finset.mem_range.mpr (by omega)))
  have H : ∃ n, 0 < n ∧ S x n = S x (r+1) := ⟨r+1,by omega,rfl⟩
  let n := Nat.find H
  have hn : 0 < n ∧ S x n = S x (r+1) := Nat.find_spec H
  refine ⟨n, ⟨hn.1,h.2 n,?_⟩,shift_high h.1 n,?_⟩
  · intro i hi hlt
    have hh : S x i ≠ S x (r+1) := fun e => Nat.find_min H hlt ⟨hi,e⟩
    have := ge i hi
    omega
  · intro i
    have g := ge (n+i) (by omega)
    rw [S_add x n i] at g
    omega


def Edge (x y n : ℕ) :=
  Word x n ∧ (∀ i, i ≤ n → 320 ≤ T^[i] x) ∧ T^[n] x = y

def Last (x y : ℕ) :=
  ∃ n, Edge x y n ∧ ∀ k z, Edge x z k → k ≤ n

theorem maximal {x : ℕ} (h : Root x) : ∃ y, Last x y ∧ Root y := by
  obtain ⟨n,hw,he⟩ := successor h
  refine ⟨_,⟨n,⟨hw, fun i _ => h.1 i,rfl⟩,?_⟩,he⟩
  intro k z hk
  exact le_of_not_gt (fun hlt => later hk.1 hw.1 hlt he)

theorem deterministic {x y z : ℕ} (h : Last x y) (g : Last x z) : y = z := by
  obtain ⟨n,he,hn⟩ := h
  obtain ⟨m,hf,hm⟩ := g
  have : m = n := le_antisymm (hn _ _ hf) (hm _ _ he)
  subst m
  exact he.2.2.symm.trans hf.2.2

def Closed (R : ℕ → Prop) :=
  (∃ x, R x) ∧ ∀ x, R x → ∃ y, Last x y ∧ R y

theorem closed_high {R : ℕ → Prop} (hr : Closed R) {x : ℕ} (h : R x) : High x := by
  intro n
  induction n using Nat.strong_induction_on generalizing x with
  | ind n ih =>
    obtain ⟨y,⟨k,hk,_⟩,hy⟩ := hr.2 _ h
    by_cases hn : n ≤ k
    · exact hk.2.1 n hn
    have hpos := hk.1.1
    have g := ih (n-k) (by omega) hy
    rw [← hk.2.2,← Function.iterate_add_apply, Nat.sub_add_cancel (by omega)] at g
    exact g

theorem equivalent : (∃ x : ℕ, 0 < x ∧ ¬ Hits x) ↔ ∃ R, Closed R := by
  constructor
  · rintro ⟨x,hx,h⟩
    obtain ⟨n,hn⟩ := reaches_root ((high_iff hx).mpr h)
    exact ⟨Root,⟨_,hn⟩,fun _ => maximal⟩
  · rintro ⟨R,hr⟩
    obtain ⟨x,hx⟩ := hr.1
    have hh := closed_high hr hx
    have hb : 320 ≤ x := hh 0
    exact ⟨x, by omega, (high_iff (by omega : 0 < x)).mp hh⟩

theorem grade_bound {x n : ℕ} (hw : Word x n) :
    S x n ≤ 2 ∧ (1 < n → S x n ≤ 1) := by
  have h1 : S x 1 ≤ 2 := by
    rw [show 1=0+1 from rfl,S_step,S_zero]
    split <;> omega
  have h2 : 1 < n → S x n ≤ 1 := by
    intro hi
    have := hw.2.2 1 (by decide) hi
    omega
  refine ⟨?_,h2⟩
  by_cases h : 1 < n
  · exact le_trans (h2 h) (by decide)
  have := hw.1
  rwa [show n=1 by omega]

theorem finite_test {x y n : ℕ} (h : Edge x y n) : n < 90*x^5 :=
  short (fun i hi => h.2.1 i hi.le) (grade_bound h.1).1
    (by have := h.2.1 n le_rfl; omega)

theorem shape {x n : ℕ} (hw : Word x n) :
    n = 1 ∨ n = 3 ∨ (n = 5 ∧ S x n = 0) ∨ 8 ≤ n := by
  have h := hw.1
  have g := hw.2.1
  have u := (grade_bound hw).2
  unfold S at g u ⊢
  by_cases hh : n < 8
  · have : n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 := by omega
    rcases this with e|e|e|e|e|e|e <;> omega
  · omega

theorem decrease {x y n : ℕ} (h : Edge x y n) (hn : 3 < n) : y < x := by
  have hx : 320 ≤ x := h.2.1 0 (by omega)
  have g : ∀ b : ℕ, S x n ≤ b → 3^b * (31^5)^n < (32^5)^n → y < x := by
    intro b hb hp
    have hh := small_score (fun i hi => h.2.1 i hi.le) hb
    rw [h.2.2,mul_assoc (x^5),Nat.mul_comm _ (3^b)] at hh
    by_contra hc
    have hp' := Nat.mul_lt_mul_of_pos_left hp (show 0 < x^5 by positivity)
    exact (not_lt.mpr (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by omega : x ≤ y) 5)))
      (lt_of_le_of_lt hh hp')
  rcases shape h.1 with h1|h3|⟨h5,hz⟩|h8
  · omega
  · omega
  · exact g 0 (by omega) (by rw [h5]; decide)
  · apply g 1 (by have := (grade_bound h.1).2 (by omega); omega)
    suffices ∀ m : ℕ, 8 ≤ m → 3^1*(31^5)^m < (32^5)^m from this n h8
    intro m hm
    induction m,hm using Nat.le_induction with
    | base => decide
    | succ m _ ih =>
      rw [pow_succ (31^5),pow_succ (32^5), ← mul_assoc]
      exact lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right ih (by decide))
        (Nat.mul_le_mul_left _ (by decide))


theorem on_section {x : ℕ} (h : Root x) : ∃ u : ℕ, 81 ≤ u ∧ x + 1 = 4*u := by
  have h0 : 320 ≤ x := h.1 0
  have h2 := h.2 2
  rw [S_step,S_step,S_zero] at h2
  simp only [Function.iterate_one,Function.iterate_zero_apply] at h2
  have hodd : x%2 ≠ 0 := by split_ifs at h2 <;> omega
  have hodd' : T x % 2 ≠ 0 := by split_ifs at h2 <;> omega
  unfold T at hodd'
  refine ⟨(x+1)/4,?_⟩
  split at hodd' <;> omega

def Up (u v : ℕ) :=
  (u%2 = 0 ∧ 2*v = 3*u) ∨ (u%8 = 7 ∧ 8*v = 9*u + 1)

theorem increasing {x y u v n : ℕ} (h : Edge x y n)
    (hu : x+1 = 4*u) (hv : y+1 = 4*v) (hxy : x ≤ y) : Up u v := by
  have h3 : n ≤ 3 := le_of_not_gt (fun g => Nat.not_lt.mpr hxy (decrease h g))
  have eq := h.2.2
  rcases shape h.1 with h1|h'|h5|h8
  · rw [h1,Function.iterate_one] at eq
    unfold T at eq
    left
    split at eq <;> omega
  · rw [h',Function.iterate_succ_apply',Function.iterate_succ_apply',
      Function.iterate_one] at eq
    right
    have hq := (grade_bound h.1).2 (by omega)
    rw [h',S_step,S_step,S_step,S_zero] at hq
    simp only [Function.iterate_succ_apply',Function.iterate_zero_apply] at hq
    have h2 : T (T x)%2=0 := by
      have hh : x%2≠0 := by omega
      have hg : T x%2≠0 := by unfold T; split <;> omega
      split_ifs at hq <;> omega
    rw [show T (T (T x)) = T (T x)/2 from by rw [T, ite_eq_left h2] ] at eq
    have hey : 2*y = T (T x) := by omega
    unfold T at hey
    split_ifs at hey <;> omega
  · omega
  · omega

theorem exact_growth {u v : ℕ} (hu : 81 ≤ u) :
    Up u v ↔ ∃ n, Edge (4*u-1) (4*v-1) n ∧ u < v := by
  constructor
  · rintro (⟨he,eq⟩|⟨he,eq⟩)
    · have h0 : T (4*u-1) = 4*v-1 := by unfold T; split <;> omega
      refine ⟨1,⟨⟨by decide,?_,?_⟩,?_,h0⟩,by omega⟩
      · rw [S_step,S_zero,Function.iterate_zero_apply]; split <;> omega
      · intro i hi hh; omega
      · intro i hi
        rcases (show i=0 ∨ i=1 by omega) with e|e
        · rw [e,Function.iterate_zero_apply]; omega
        · rw [e,Function.iterate_one,h0]; omega
    · let x := 4*u-1
      have hx : 320 ≤ x := by unfold x; omega
      have h0 : x % 2 = 1 := by unfold x; omega
      have h1 : T x % 2 = 1 ∧ 320 ≤ T x := by unfold x T; split <;> omega
      have h2 : T (T x) % 2 = 0 ∧ 320 ≤ T (T x) := by
        unfold x T; split_ifs <;> omega
      have h3 : T (T (T x)) = 4*v-1 := by unfold x T; split_ifs <;> omega
      have s1 : S x 1 = 2 := by rw [S_step,S_zero,Function.iterate_zero_apply,h0]; decide
      have s2 : S x 2 = 4 := by rw [S_step,s1,Function.iterate_one,h1.1]; decide
      have s3 : S x 3 = 1 := by
        rw [S_step,s2,Function.iterate_succ_apply',Function.iterate_one,h2.1]; decide
      have hw : Word x 3 := by
        refine ⟨by decide,by omega,?_⟩
        intro i hi hh
        rcases (show i=1 ∨ i=2 by omega) with e|e <;> rw [e] <;> omega
      refine ⟨3,⟨hw,?_,h3⟩,by omega⟩
      intro i hi
      change 320 ≤ T^[i] x
      rcases (show i=0 ∨ i=1 ∨ i=2 ∨ i=3 by omega) with e|e|e|e <;> rw [e]
      · exact hx
      · exact h1.2
      · exact h2.2
      · change 320 ≤ T (T (T x))
        omega
  · rintro ⟨n,h,hl⟩
    exact increasing h (by omega) (by omega) (by omega)

theorem partial_bijection (u v w : ℕ) :
    (Up u v → Up u w → v = w) ∧ (Up v u → Up w u → v = w) := by
  unfold Up; omega

#print axioms checked
#print axioms equivalent
#print axioms deterministic
#print axioms finite_test
#print axioms on_section
#print axioms decrease
#print axioms exact_growth
#print axioms partial_bijection
end ThreeFifths
