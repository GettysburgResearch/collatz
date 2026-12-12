import Std

/-!
The threshold at the distinguished denominator in MESH.md.
This module checks the central dichotomy for positive integer starts.
It does not use or prove the adjacent mesh estimates.
-/

namespace Weights12.Mesh

def T (x : Nat) := if x%2=0 then x/2 else (3*x+1)/2

def run (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => T (run x n)

def Q (x : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => Q x n + run x n % 2

def arrives (x : Nat) := ∃ j, run x j = 1

theorem step_add (x z : Nat) : T (x+2*z) = T x + 3^(x%2)*z := by
  by_cases h : x%2=0
  · simp [T, h]
    omega
  · have hx : x%2=1 := by omega
    simp [T, hx]
    omega

theorem lift (x v n k : Nat) :
    run (x+2^(n+k)*v) n = run x n + 2^k*(3^(Q x n)*v) ∧
    Q (x+2^(n+k)*v) n = Q x n := by
  induction n generalizing k with
  | zero => simp [run, Q]
  | succ n ih =>
    obtain ⟨h, g⟩ := ih (k+1)
    rw [show n+(k+1)=n+1+k by omega, show 2^(k+1)=2*2^k from Nat.pow_succ', Nat.mul_assoc 2] at h
    rw [show n+(k+1)=n+1+k by omega] at g
    rw [run, run, Q, Q, g, h, step_add, Nat.pow_add 3]
    exact ⟨by ac_rfl, by omega⟩

theorem concat (x m n : Nat) :
    run x (m+n) = run (run x m) n ∧
    Q x (m+n) = Q x m + Q (run x m) n := by
  induction n with
  | zero => simp [run, Q]
  | succ n ih =>
    rw [← Nat.add_assoc, run, run, Q, Q, ih.1, ih.2]
    exact ⟨rfl, Nat.add_assoc _ _ _⟩

theorem center (x a R L : Nat) :
    Q (x+2^R*a) (R+L) = Q x R + Q (run x R + 3^(Q x R)*a) L := by
  obtain ⟨h, g⟩ := lift x a R 0
  simp only [Nat.add_zero, Nat.pow_zero, Nat.one_mul] at h g
  rw [(concat _ _ _).2, g, h]

theorem odd_pow (n : Nat) : 3^n%2=1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_mod, ih]

theorem flip (x b a n : Nat) (hb : b%2=1) :
    Q (x+b*(a+2^n)) n = Q (x+b*a) n ∧
    run (x+b*(a+2^n)) n%2 + run (x+b*a) n%2 = 1 := by
  obtain ⟨h, g⟩ := lift (x+b*a) b n 0
  simp only [Nat.add_zero, Nat.pow_zero, Nat.one_mul] at h g
  rw [Nat.mul_add, ← Nat.add_assoc, Nat.mul_comm b (2^n), h, g]
  have eq : 3^(Q (x+b*a) n)*b%2=1 := by
    rw [Nat.mul_mod, odd_pow, hb]
  omega

def total (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => total f n + f n

theorem total_split (f : Nat → Nat) (n m : Nat) :
    total f (n+m)=total f n + total (fun a => f (a+n)) m := by
  induction m with
  | zero => simp [total]
  | succ m ih =>
    rw [← Nat.add_assoc, total, ih, total, Nat.add_comm m n, Nat.add_assoc]

theorem total_add (f g : Nat → Nat) (n : Nat) :
    total (fun a => f a+g a) n = total f n + total g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [total, ih]
    omega

theorem total_mul (c : Nat) (f : Nat → Nat) (n : Nat) :
    total (fun a => c*f a) n = c*total f n := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [total, ih, total, Nat.mul_add]

theorem total_const (c n : Nat) : total (fun _ => c) n = c*n := by
  induction n with
  | zero => simp [total]
  | succ n ih => rw [total, ih, Nat.mul_succ]

theorem total_le {f g : Nat → Nat} (h : ∀ a, f a ≤ g a) (n : Nat) :
    total f n ≤ total g n := by
  induction n with
  | zero => exact Nat.le_refl 0
  | succ n ih => exact Nat.add_le_add ih (h n)

-- Squared deviation from the mean, on the doubled scale.
def dev (n q : Nat) := (((2:Int)*q-n)^2).toNat

theorem dev_cast (n q : Nat) : (dev n q:Int) = (2*(q:Int)-n)^2 := by
  exact Int.toNat_of_nonneg (Int.sq_nonneg _)

theorem dev_pair (n q a b : Nat) (h : b+a=1) :
    dev (n+1) (q+a) + dev (n+1) (q+b)=2*dev n q + 2 := by
  apply Int.ofNat_inj.mp
  simp only [Int.natCast_add, Int.natCast_mul, dev_cast, Int.natCast_one,
             show ((2:Nat):Int)=2 from rfl]
  rcases (show (a=1 ∧ b=0) ∨ (a=0 ∧ b=1) by omega) with ⟨ha,hb⟩ | ⟨ha,hb⟩
  · subst a b
    simp only [Int.natCast_one, Int.natCast_zero]
    grind
  · subst a b
    simp only [Int.natCast_one, Int.natCast_zero]
    grind

def energy (x b n : Nat) (a : Nat) := dev n (Q (x+b*a) n)

theorem second_moment (x b n : Nat) (hb : b%2=1) :
    total (energy x b n) (2^n) = n*2^n := by
  induction n with
  | zero => simp [total, energy, Q, dev]
  | succ n ih =>
    have h : (fun a => energy x b (n+1) a + energy x b (n+1) (a+2^n)) =
        (fun a => 2*energy x b n a+2) := by
      funext a
      obtain ⟨p, q⟩ := flip x b a n hb
      unfold energy
      simp only [Q, p]
      exact dev_pair _ _ _ _ q
    rw [Nat.pow_succ, Nat.mul_two, total_split, ← total_add, h, total_add,
        total_mul, total_const, ih]
    grind

theorem dev_bound (d n q : Nat)
    (h : n+d^2≤2*q ∨ 2*q+d^2≤n) : d^4 ≤ dev n q := by
  apply Int.ofNat_le.mp
  rw [dev_cast]
  have hh : ((d^4:Nat):Int) = ((d^2:Nat):Int) * ((d^2:Nat):Int) := by
    rw [show d^4=d^2*d^2 by grind, Int.natCast_mul]
  rw [hh]
  rcases h with h | h
  · rw [Int.pow_succ, Int.pow_one]
    exact Int.mul_self_le_mul_self (by omega) (by omega)
  · have z := Int.mul_self_le_mul_self
        (show 0≤((d^2:Nat):Int) by omega)
        (show ((d^2:Nat):Int) ≤ (n:Int)-2*q by omega)
    grind

-- The long-run odd count lies near one half after reaching one.
theorem ones (n : Nat) : 2*Q 1 n ≤ n+1 := by
  match n with
  | 0 => decide
  | 1 => decide
  | n+2 =>
    have ih := ones n
    rw [Nat.add_comm n 2, (concat _ _ _).2]
    have h : run 1 2 = 1 := by decide
    have q : Q 1 2 = 1 := by decide
    rw [h, q]
    omega

theorem q_le (x n : Nat) : Q x n ≤ n := by
  induction n with
  | zero => exact Nat.le_refl 0
  | succ n ih =>
    rw [Q]
    omega

theorem arrived_upper {x j : Nat} (h : run x j=1) (n : Nat) :
    2*Q x n ≤ n+j+1 := by
  by_cases e : j≤n
  · obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le e
    rw [(concat _ _ _).2, h]
    have := ones m
    have := q_le x j
    omega
  · have := q_le x n
    omega

-- Every odd input on an orbit missing one is at least three.
theorem T_pos {x : Nat} (h : 0<x) : 0<T x := by
  unfold T
  split <;> omega

theorem positive {x : Nat} (h : 0<x) (n : Nat) : 0<run x n := by
  induction n with
  | zero => exact h
  | succ n ih => exact T_pos ih

theorem scale {x : Nat} (h : 1<x) :
    2^4 * (T x)^4 ≤ 2^(7*(x%2))*x^4 := by
  rw [← Nat.mul_pow]
  by_cases e : x%2=0
  · have hx : 2*T x=x := by simp [T, e]; omega
    simp [e, hx]
  · have hx : x%2=1 := by omega
    have hy : 3*(2*T x) ≤ 10*x := by simp [T, hx]; omega
    have hs := Nat.pow_le_pow_left hy 4
    rw [Nat.mul_pow, Nat.mul_pow 10] at hs
    rw [hx]
    omega

theorem missed_product {x : Nat} (hx : 0<x) (hm : ¬ arrives x) (n : Nat) :
    2^(4*n)*(run x n)^4 ≤ 2^(7*Q x n)*x^4 := by
  induction n with
  | zero => simp [run, Q]
  | succ n ih =>
    have h := positive hx n
    have e : run x n ≠ 1 := fun eq => hm ⟨n, eq⟩
    have g := scale (show 1 < run x n by omega)
    rw [run, Q, Nat.mul_succ, Nat.pow_add, Nat.mul_add 7, Nat.pow_add 2]
    have a := Nat.mul_le_mul_left (2^(4*n)) g
    have b := Nat.mul_le_mul_left (2^(7*(run x n%2))) ih
    grind

theorem missed_lower {x : Nat} (hx : 0<x) (hm : ¬ arrives x) (n : Nat) :
    4*n ≤ 7*Q x n + 4*x := by
  have h := missed_product hx hm n
  have e := Nat.pow_pos (positive hx n) (n:=4)
  have g := Nat.pow_le_pow_left (Nat.le_of_lt (Nat.lt_two_pow_self (n:=x))) 4
  apply (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp
  rw [Nat.pow_add, Nat.mul_comm 4 x, Nat.pow_mul 2 x 4]
  exact Nat.le_trans (Nat.le_trans (Nat.le_mul_of_pos_right _ e) h)
    (Nat.mul_le_mul_left _ g)

def L (d : Nat) := 2*d^3

def R (d : Nat) := 28*d^2

def H (d : Nat) := d^3+15*d^2

def N (d : Nat) := 2^(L d)

-- The equally spaced samples of MESH.md at denominator N.
def flag (x d a : Nat) :=
  if H d ≤ Q (x+2^(R d)*a) (R d + L d) then 1 else 0

def count (x d : Nat) := total (flag x d) (N d)

def cost (x d a : Nat) :=
  energy (run x (R d)) (3^(Q x (R d))) (L d) a

theorem tail {x d : Nat} (hd : 0<d) {f : Nat → Nat}
    (h : ∀ a, d^4*f a ≤ cost x d a) :
    d*total f (N d) ≤ 2*N d := by
  have z := total_le h (N d)
  rw [total_mul] at z
  unfold cost N at z
  rw [second_moment _ _ _ (odd_pow _)] at z
  apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos hd (n:=3))
  calc
    _ = d^4 * total f (N d) := by rw [← Nat.mul_assoc, ← Nat.pow_succ]
    _ ≤ L d * N d := z
    _ = _ := by unfold L; ac_rfl

theorem small_count {x j d : Nat} (h : run x j=1) (hd : j+1 ≤ d) :
    d*count x d ≤ 2*N d := by
  unfold count
  apply tail (x:=x) (by omega)
  intro a
  unfold flag
  split
  · rename_i hit
    rw [center] at hit
    rw [Nat.mul_one]
    apply dev_bound
    left
    have hi := arrived_upper h (R d)
    have hh : d≤d^2 := Nat.le_self_pow (by decide) d
    unfold H R L at *
    omega
  · simp

theorem large_count {x d : Nat} (hx : 0<x) (hm : ¬ arrives x) (hd : 2*x ≤ d) :
    d*(N d-count x d) ≤ 2*N d := by
  let misses := fun a => 1-flag x d a
  have heq : (fun a => misses a + flag x d a) = (fun _ => 1) := by
    funext a
    unfold misses flag
    split <;> decide
  have hs : total misses (N d)+count x d=N d := by
    unfold count
    rw [← total_add, heq, total_const, Nat.one_mul]
  rw [show N d-count x d=total misses (N d) by omega]
  apply tail (x:=x) (by omega)
  intro a
  unfold misses flag
  split
  · simp
  · rename_i miss
    rw [center] at miss
    rw [Nat.sub_zero, Nat.mul_one]
    apply dev_bound
    right
    have hi := missed_lower hx hm (R d)
    have hh : d≤d^2 := Nat.le_self_pow (by decide) d
    unfold H R L at *
    omega

-- Infinitely many half-empty tables.
def dips (x : Nat) := ∀ k, ∃ d, k≤d ∧ 2*count x d ≤ N d

theorem reduction {x : Nat} (hx : 0<x) : arrives x ↔ dips x := by
  constructor
  · rintro ⟨j, h⟩ k
    let d := k+j+4
    have hd : 4≤d := by unfold d; omega
    have low := small_count (d:=d) h (by unfold d; omega)
    have hlow := Nat.le_trans (Nat.mul_le_mul_right _ hd) low
    exact ⟨d, by unfold d; omega, by omega⟩
  · intro p
    apply Classical.byContradiction
    intro hm
    obtain ⟨d,hd,e⟩ := p (2*x+5)
    have he : 5 ≤ d := by omega
    have high := large_count (d:=d) hx hm (by omega)
    have hhigh := Nat.le_trans (Nat.mul_le_mul_right _ he) high
    have hp : 0<N d := Nat.two_pow_pos _
    omega

theorem all_starts :
    (∀ x, 0<x → arrives x) ↔ (∀ x, 0<x → dips x) :=
  ⟨fun h x hx => (reduction hx).mp (h x hx),
   fun h x hx => (reduction hx).mpr (h x hx)⟩

-- The rounded samples at an arbitrary positive integer denominator.
def sample (x d m a : Nat) :=
  x+2*((2^(R d+L d)*a+m)/(2*m))

def occupancy (x d m : Nat) :=
  total (fun a => if H d ≤ Q (sample x d m a) (R d + L d) then 1 else 0) m

theorem center_sample (x d a : Nat) (hd : 0<d) :
    sample x d (N d) a = x+2^(R d)*a := by
  have hr : 0<R d := Nat.mul_pos (by decide) (Nat.pow_pos hd)
  obtain ⟨s, eq⟩ : ∃ s, R d = s+1 := ⟨R d-1, by omega⟩
  have hn : 0<N d := Nat.two_pow_pos _
  have h : 2^(R d+L d)*a = (2^s*a)*(2*N d) := by
    unfold N
    rw [eq, Nat.pow_add, Nat.pow_succ]
    ac_rfl
  unfold sample
  rw [h, Nat.add_comm _ (N d), Nat.add_mul_div_right _ _ (show 0<2*N d by omega),
      Nat.div_eq_of_lt (show N d<2*N d by omega), Nat.zero_add, eq, Nat.pow_succ]
  ac_rfl

theorem center_count (x d : Nat) (hd : 0<d) :
    occupancy x d (N d) = count x d := by
  unfold occupancy count flag
  simp only [fun a => center_sample x d a hd]

theorem exact_test {x : Nat} (hx : 0<x) :
    arrives x ↔ ∀ k, ∃ d, k≤d ∧ 2*occupancy x d (N d) ≤ N d := by
  rw [reduction hx]
  constructor
  · intro h k
    obtain ⟨d,hd,he⟩ := h (k+1)
    exact ⟨d, by omega, by rw [center_count _ _ (by omega)]; exact he⟩
  · intro h k
    obtain ⟨d,hd,he⟩ := h (k+1)
    rw [center_count _ _ (by omega)] at he
    exact ⟨d, by omega, he⟩

theorem odd_suffices (h : ∀ x, 0<x → x%2=1 → arrives x)
    (x : Nat) (hx : 0<x) : arrives x := by
  induction x using Nat.strongRecOn with
  | ind x ih =>
    by_cases e : x%2=1
    · exact h x hx e
    · have he : x%2=0 := by omega
      have h1 : run x 1 = x/2 := by simp [run, T, he]
      obtain ⟨t, ht⟩ := ih (x/2) (by omega) (by omega)
      exact ⟨1+t, by rw [(concat _ _ _).1, h1, ht]⟩

theorem odd_mesh_test :
    (∀ x, 0<x → arrives x) ↔
      (∀ x, 0<x → x%2=1 → ∀ k, ∃ d, k≤d ∧ 2*occupancy x d (N d) ≤ N d) :=
  ⟨fun h x hx _ => (exact_test hx).mp (h x hx),
   fun h => odd_suffices (fun x hx he => (exact_test hx).mpr (h x hx he))⟩

end Weights12.Mesh

#print axioms Weights12.Mesh.center
#print axioms Weights12.Mesh.second_moment
#print axioms Weights12.Mesh.missed_lower
#print axioms Weights12.Mesh.small_count
#print axioms Weights12.Mesh.large_count
#print axioms Weights12.Mesh.reduction
#print axioms Weights12.Mesh.all_starts

#print axioms Weights12.Mesh.center_count
#print axioms Weights12.Mesh.odd_mesh_test
