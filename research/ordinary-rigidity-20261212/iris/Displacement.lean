/-
The grade martingale and the bit test for translations.
Lean 4.36.0 with Mathlib v4.36.0. See DISPLACEMENT.md.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Rat.BigOperators
import Mathlib.Data.Nat.Find
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

open Finset
namespace Displacement

set_option maxHeartbeats 800000

def step (x : ℕ) := if x % 2 = 0 then x / 2 else 3*(x / 2)+2

def run : ℕ → ℕ → ℕ
  | 0,x => x
  | t+1,x => step (run t x)

def grade : ℕ → ℕ → ℕ
  | 0, _ => 0
  | t+1,x => grade t x + run t x % 2

def letter (t x : ℕ) := run t x % 2

lemma step_eq (x : ℕ) : 2 * step x = 3^(x%2) * x + x%2 := by
  unfold step
  split
  · next hz => rw [hz,pow_zero,one_mul]; omega
  · next hz => rw [show x%2 = 1 by omega,pow_one]; omega

lemma step_lift (x y : ℕ) : step (x+2*y) = step x + 3^(x%2)*y := by
  have h := step_eq (x+2*y)
  rw [show (x+2*y)%2 = x%2 by omega] at h
  nlinarith [step_eq x]

lemma lift (t x y : ℕ) :
    grade t (x+2^t*y) = grade t x ∧
    run t (x+2^t*y) = run t x + 3^(grade t x)*y := by
  induction t generalizing y with
  | zero => simp [grade,run]
  | succ t ih =>
    obtain ⟨g,r⟩ := ih (2*y)
    rw [pow_succ, mul_assoc, grade, grade, run, run, g, r,
      show 3^(grade t x)*(2*y) = 2*(3^(grade t x)*y) by ring,step_lift,pow_add]
    constructor
    · omega
    · ring

lemma lift_le {s t : ℕ} (h : s ≤ t) (x : ℕ) :
    grade s (x+2^t) = grade s x := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le h
  rw [pow_add]
  exact (lift s x (2^d)).1

lemma three_odd (t : ℕ) : (3^t)%2 = 1 := by
  induction t with
  | zero => decide
  | succ t ih => rw [pow_succ]; omega

lemma flip (t x : ℕ) : letter t (x+2^t) = 1 - letter t x := by
  have r := (lift t x 1).2
  rw [mul_one,mul_one] at r
  unfold letter
  rw [r]
  have := three_odd (grade t x)
  omega

/-- The numerator of the real offset at date t. -/
def carry : ℕ → ℕ → ℕ
  | 0,_ => 0
  | t+1,x => 3^(letter t x) * carry t x + 2^t * letter t x

lemma affine (t x : ℕ) :
    2^t * run t x = 3^(grade t x)*x + carry t x := by
  induction t with
  | zero => simp [run,grade,carry]
  | succ t ih =>
    rw [pow_succ,run,mul_assoc,step_eq,grade,carry,pow_add]
    unfold letter
    rw [mul_add, mul_left_comm (2^t),ih]
    ring

lemma coast {u x y : ℕ} (l : ℕ)
    (eq : ∀ j < l, letter (u+j) x = letter (u+j) y) :
    ∃ r : ℕ, grade (u+l) x = grade u x + r ∧
      grade (u+l) y = grade u y + r ∧
      carry (u+l) x + 3^r * carry u y = carry (u+l) y + 3^r * carry u x := by
  induction l with
  | zero => refine ⟨0,?_⟩; simp [add_comm]
  | succ l ih =>
    obtain ⟨r,g,g',c⟩ := ih (fun j hj => eq j (by omega))
    have e := eq l (by omega)
    refine ⟨r + letter (u+l) y, ?_, ?_, ?_⟩
    · rw [Nat.add_succ, grade, g, ← e, ← add_assoc]
      rfl
    · rw [Nat.add_succ, grade, g', ← add_assoc]
      rfl
    · rw [Nat.add_succ,carry,carry,e,pow_add (3:ℕ)]
      nlinarith [congrArg (fun z : ℕ => 3^(letter (u+l) y) * z) c]


lemma near {N X Y D : ℕ} (hd : 0<D) (p : X%2 = Y%2)
    (lo : 2*D*Y < N + 2*D*X+D) (hi : N+2*D*X < 2*D*Y+D) :
    (N/D)%4 = 0 ∨ (N/D)%4 = 3 := by
  have hv := Nat.div_add_mod N D
  have hr := Nat.mod_lt N hd
  have a : N/D+2*X ≤ 2*Y := by
    by_contra! he
    have hl := Nat.mul_le_mul_left D (show 2*Y+1 ≤ N/D + 2*X by omega)
    linarith only [hl,hi,hv,Nat.zero_le (N%D)]
  have b : 2*Y ≤ N/D+2*X+1 := by
    by_contra! he
    have hl := Nat.mul_le_mul_left D (show N/D + 2*X+2 ≤ 2*Y by omega)
    linarith only [hl,lo,hv,hr]
  omega

def change (t N : ℕ) : Prop := (N/2^t)%2 ≠ (N/2^(t-1))%2

lemma quiet {N X Y t : ℕ} (ht : 0<t) (p : X%2 = Y%2)
    (lo : 2^t*Y < N + 2^t*X + 2^(t-1)) (hi : N+2^t*X < 2^t*Y+2^(t-1)) :
    ¬ change t N := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero ht.ne'
  rw [pow_succ, Nat.mul_comm (2^k) 2, Nat.succ_sub_one] at lo hi
  have ne := near (by positivity : 0 < 2^k) p lo hi
  unfold change
  rw [pow_succ,← Nat.div_div_eq_div_mul,Nat.succ_sub_one]
  omega

/-- A sighting with equal incoming grades and sufficiently small
    contracted intercepts forces a mixed letter in the tested block. -/
theorem sighting {u l x h : ℕ} (date : 0 < u+l)
    (g : grade u x = grade u (x+h))
    (bound : ∀ r, grade (u+l) x = grade u x+r →
      3^r * (carry u x + carry u (x+h)) < 2^(u+l-1))
    (obs : change (u+l) (h*3^(grade (u+l) x))) :
    ∃ j ≤ l, letter (u+j) x ≠ letter (u+j) (x+h) := by
  by_contra! eq
  obtain ⟨r,r₁,r₂,c⟩ := coast l (fun j hj => eq j hj.le)
  have p := eq l le_rfl
  have eqg : grade (u+l) x = grade (u+l) (x+h) := by omega
  have e := affine (u+l) x
  have e' := affine (u+l) (x+h)
  rw [← eqg] at e'
  have bd := bound r r₁
  apply (quiet (N:=h*3^(grade (u+l) x)) (t:=u+l) date p _ _) obs
  · linarith only [e,e',c,bd,Nat.zero_le (3^r * carry u x)]
  · linarith only [e,e',c,bd,Nat.zero_le (3^r * carry u (x+h))]

/-- Signed difference of odd counts. -/
def gap (h t x : ℕ) : ℚ := (grade t (x+h) : ℚ) - grade t x
def delta (h t x : ℕ) : ℚ := (letter t (x+h) : ℚ) - letter t x
def mixed (h t x : ℕ) : ℚ := if letter t x = letter t (x+h) then 0 else 1

lemma mixed_eq (h t x : ℕ) : (delta h t x)^2 = mixed h t x := by
  have tr : ∀ y, letter t y = 0 ∨ letter t y = 1 := by
    intro y
    unfold letter
    omega
  unfold mixed delta
  rcases tr x with a|a <;> rcases tr (x+h) with b|b <;> norm_num [a,b]

lemma gap_add (h t x : ℕ) : gap h (t+1) x = gap h t x + delta h t x := by
  unfold gap delta letter
  rw [grade,grade]
  push_cast
  ring

lemma gap_lift {s t : ℕ} (le : s ≤ t) (h x : ℕ) : gap h s (x+2^t) = gap h s x := by
  unfold gap
  rw [Nat.add_right_comm, lift_le le, lift_le le]

lemma delta_lift (h t x : ℕ) : delta h t (x+2^t) = -delta h t x := by
  unfold delta
  rw [Nat.add_right_comm, flip, flip]
  have tr : ∀ y, letter t y ≤ 1 := by
    intro y
    unfold letter
    omega
  rw [Nat.cast_sub (tr _),Nat.cast_sub (tr _)]
  ring

def avg (t : ℕ) (f : ℕ → ℚ) : ℚ := (∑ x ∈ range (2^t), f x) / 2^t

lemma avg_succ (t : ℕ) (f : ℕ → ℚ) :
    avg (t+1) f = avg t (fun x => (f x+f (x+2^t))/2) := by
  unfold avg
  rw [pow_succ,Nat.mul_two,sum_range_add,pow_succ]
  simp_rw [div_eq_mul_inv]
  rw [← Finset.sum_mul, sum_add_distrib]
  simp_rw [Nat.add_comm (2^t)]
  ring

lemma avg_add (t : ℕ) (f g : ℕ → ℚ) :
    avg t (fun x => f x + g x) = avg t f + avg t g := by
  simp [avg,sum_add_distrib,add_div]

lemma avg_smul (t : ℕ) (a : ℚ) (f : ℕ → ℚ) :
    avg t (fun x => a * f x) = a * avg t f := by
  unfold avg
  rw [← Finset.mul_sum, mul_div_assoc]

lemma avg_const (t : ℕ) (a : ℚ) : avg t (fun _ => a) = a := by
  simp [avg]

lemma avg_mono {t : ℕ} {f g : ℕ → ℚ} (h : ∀ x, f x ≤ g x) :
    avg t f ≤ avg t g :=
  div_le_div_of_nonneg_right (sum_le_sum (fun x _ => h x)) (by positivity)

def moment (a h t k : ℕ) : ℚ :=
  avg (a+t) (fun x => (gap h (a+t) x - gap h a x)^k)

theorem second (a h t : ℕ) :
    moment a h t 2 = ∑ j ∈ range t, avg (a+j) (mixed h (a+j)) := by
  induction t with
  | zero => simp [moment, avg_const]
  | succ t ih =>
    rw [sum_range_succ,← ih]
    unfold moment
    rw [Nat.add_succ, avg_succ, ← avg_add]
    congr 1
    funext x
    rw [gap_add,gap_add,delta_lift,gap_lift le_rfl,
      gap_lift (Nat.le_add_right _ _),← mixed_eq]
    ring

lemma second_le (a h t : ℕ) : moment a h t 2 ≤ t := by
  rw [second]
  have hm : ∀ j, avg (a+j) (mixed h (a+j)) ≤ 1 := by
    intro j
    rw [← avg_const (a+j) 1]
    apply avg_mono
    intro x
    unfold mixed
    split <;> norm_num
  exact le_trans (sum_le_sum (s:=range t) (fun j _ => hm j)) (by simp)

lemma stair {u v : ℚ} (hv : v^2 = 0 ∨ v^2 = 1) :
    ((u+v)^4+(u-v)^4)/2 ≤ u^4 + 6*u^2+1 := by
  have eq : ((u+v)^4+(u-v)^4)/2 = u^4 + 6*u^2*v^2+(v^2)^2 := by ring
  rw [eq]
  rcases hv with hv|hv <;> rw [hv] <;> nlinarith

theorem fourth (a h t : ℕ) : moment a h t 4 ≤ 3*(t:ℚ)^2 := by
  induction t with
  | zero => simp [moment,avg_const]
  | succ t ih =>
    have hs : moment a h (t+1) 4 ≤ moment a h t 4+6*moment a h t 2+1 := by
      unfold moment
      rw [Nat.add_succ,avg_succ,← avg_smul,← avg_add,← avg_const (a+t) 1,← avg_add]
      apply avg_mono
      intro x
      rw [gap_add,gap_add,delta_lift,gap_lift le_rfl,gap_lift (Nat.le_add_right _ _)]
      convert stair (u:=gap h (a+t) x-gap h a x) (v:=delta h (a+t) x) ?_ using 1
      · ring
      · rw [mixed_eq]
        unfold mixed
        split <;> simp
    push_cast
    nlinarith [second_le a h t]

def capacity (h t : ℕ) := avg t (fun x => |gap h t x|)

theorem capacity_mono (h : ℕ) : Monotone (capacity h) := by
  apply monotone_nat_of_le_succ
  intro t
  unfold capacity
  rw [avg_succ]
  apply avg_mono
  intro x
  rw [gap_add,gap_add,delta_lift,gap_lift le_rfl]
  have aux := abs_add_le (gap h t x + delta h t x) (gap h t x + -delta h t x)
  rw [show gap h t x + delta h t x + (gap h t x + -delta h t x) =
      2*gap h t x by ring, abs_mul,abs_of_pos (by norm_num : (0:ℚ)<2)] at aux
  linarith

lemma avg_stable (a h t : ℕ) :
    avg (a+t) (fun x => |gap h a x|) = capacity h a := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [Nat.add_succ,avg_succ,← ih]
    congr 1
    funext x
    rw [gap_lift (Nat.le_add_right _ _)]
    ring

lemma abs_bound (a h t : ℕ) :
    avg (a+t) (fun x => |gap h (a+t) x-gap h a x|) ≤ 2*capacity h (a+t) := by
  calc
    _ ≤ avg (a+t) (fun x => |gap h (a+t) x| + |gap h a x|) := by
      apply avg_mono
      intro x
      exact abs_sub _ _
    _ = capacity h (a+t) + capacity h a := by rw [avg_add,avg_stable]; rfl
    _ ≤ _ := by linarith [capacity_mono h (Nat.le_add_right a t)]

lemma interpolate_point (z : ℚ) {w : ℚ} (hw : 0 ≤ w) :
    3*w^2*z^2 ≤ z^4 + 2*w^3*|z| := by
  have p : 0 ≤ (|z|-w)^2*(|z|^2+2*w*|z|) := by positivity
  have e : (|z|-w)^2*(|z|^2+2*w*|z|) =
      (|z|^2)^2+2*w^3*|z|-3*w^2*|z|^2 := by ring
  rw [e,sq_abs] at p
  linarith

lemma interp (a h t : ℕ) {w : ℚ} (hw : 0 ≤ w) :
    3*w^2 * moment a h t 2 ≤ 3*(t:ℚ)^2 + (2*w^3)*(2*capacity h (a+t)) := by
  have res :
      3*w^2 * moment a h t 2 ≤ moment a h t 4 +
      (2*w^3) * avg (a+t) (fun x => |gap h (a+t) x-gap h a x|) := by
    unfold moment
    rw [← avg_smul, ← avg_smul,← avg_add]
    exact avg_mono (fun x => interpolate_point _ hw)
  exact res.trans (add_le_add (fourth a h t)
    (mul_le_mul_of_nonneg_left (abs_bound a h t) (by positivity)))

/-- Exact finite lower bound used in DISPLACEMENT §4. Every positive
    upper bound K for the final absolute-gap mean satisfies this test. -/
theorem obstruction (a h t : ℕ) {K : ℚ} (hk : 0 < K) (hc : capacity h (a+t) ≤ K) :
    (∑ j ∈ range t, avg (a+j) (mixed h (a+j)))^3 ≤ 12*K^2*(t:ℚ)^2 := by
  rw [← second]
  let V := moment a h t 2
  have pv : 0 ≤ V := by
    unfold V moment avg
    positivity
  let w := V/(2*K)
  have pw : 0 ≤ w := by unfold w; positivity
  have bound : 3*w^2 * V ≤ 3*(t:ℚ)^2 + 2*w^3*(2*K) :=
    (interp a h t pw).trans (by gcongr)
  unfold w at bound
  field_simp at bound
  change V^3 ≤ _
  linarith

def departure (h t x : ℕ) : ℚ := if gap h t x = 0 then mixed h t x else 0

lemma increment_point (h t x : ℕ) :
    (|gap h t x + delta h t x|+|gap h t x + -delta h t x|)/2 =
    |gap h t x| + departure h t x := by
  have letters : ∀ y, letter t y = 0 ∨ letter t y = 1 := by
    intro y
    unfold letter
    omega
  have low : -1 ≤ delta h t x := by
    unfold delta
    rcases letters x with a|a <;> rcases letters (x+h) with b|b <;> norm_num [a,b]
  have high : delta h t x ≤ 1 := by
    unfold delta
    rcases letters x with a|a <;> rcases letters (x+h) with b|b <;> norm_num [a,b]
  unfold departure
  by_cases hz : gap h t x = 0
  · rw [ite_eq_left hz,hz]
    unfold delta mixed
    rcases letters x with a|a <;> rcases letters (x+h) with b|b <;> norm_num [a,b]
  rw [ite_eq_right hz]
  by_cases hlt : grade t x < grade t (x+h)
  · have h₀ : (1:ℚ) ≤ gap h t x := by
      unfold gap
      rw [le_sub_iff_add_le]
      exact_mod_cast (show 1+grade t x ≤ grade t (x+h) by omega)
    rw [abs_of_nonneg (show 0 ≤ gap h t x + delta h t x by linarith),
        abs_of_nonneg (show 0 ≤ gap h t x + -delta h t x by linarith),
        abs_of_nonneg (show 0 ≤ gap h t x by linarith)]
    ring
  have he : grade t x ≠ grade t (x+h) := by
    intro he
    apply hz
    unfold gap
    rw [he,sub_self]
  have h₀ : gap h t x ≤ -1 := by
    unfold gap
    rw [sub_le_iff_le_add]
    have hh : (grade t (x+h):ℚ) + 1 ≤ grade t x := by
      exact_mod_cast (show grade t (x+h)+1 ≤ grade t x by omega)
    linarith
  rw [abs_of_nonpos (show gap h t x + delta h t x ≤ 0 by linarith),
      abs_of_nonpos (show gap h t x + -delta h t x ≤ 0 by linarith),
      abs_of_nonpos (show gap h t x ≤ 0 by linarith)]
  ring

theorem local_time (h t : ℕ) :
    capacity h t = ∑ j ∈ range t, avg j (departure h j) := by
  induction t with
  | zero => simp [capacity,gap,grade,avg_const]
  | succ t ih =>
    rw [sum_range_succ,← ih]
    unfold capacity
    rw [avg_succ,← avg_add]
    congr 1
    funext x
    rw [gap_add,gap_add,delta_lift,gap_lift le_rfl,increment_point]

theorem first (k u : ℕ) (odd : u%2 = 1) :
    capacity (2^k*u) (k+1) = 1 := by
  have flipk (x : ℕ) : letter k (x+2^k*u) = 1-letter k x := by
    unfold letter
    rw [(lift k x u).2]
    have hh : 3^(grade k x)*u % 2 = 1 := by
      rw [Nat.mul_mod,three_odd,odd]
    omega
  have single (x : ℕ) : |gap (2^k*u) (k+1) x| = 1 := by
    rw [gap_add]
    unfold gap delta
    rw [(lift k x u).1, sub_self,zero_add,flipk]
    have hh : letter k x = 0 ∨ letter k x = 1 := by unfold letter; omega
    rcases hh with hh|hh <;> norm_num [hh]
  unfold capacity
  simp_rw [single]
  apply avg_const

#print axioms sighting
#print axioms second
#print axioms fourth
#print axioms capacity_mono
#print axioms obstruction
#print axioms local_time
#print axioms first

end Displacement
